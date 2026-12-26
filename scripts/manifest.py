#!/usr/bin/env python3
"""读 packages.toml、挑 release、读 SHA256SUMS。几个脚本共用。

版本比较自己做而不是交给 `sort -V`：后者对 `0.10.0` vs `0.9.0` 是对的，但碰上
`1.0.0-rc1` 这类后缀就不一定，而没人保证仓库里没打过预发布 tag。
"""

import json
import subprocess
import tomllib
from pathlib import Path


def ver(tag: str) -> tuple:
    """把 `v1.2.3` 变成可比较的 (1, 2, 3)。认不出的段当 0。"""
    body = tag.lstrip("vV").split("-")[0].split("+")[0]
    return tuple(int(p) if p.isdigit() else 0 for p in body.split("."))


def load(path: str) -> list[dict]:
    with open(path, "rb") as f:
        return tomllib.load(f).get("source", [])


def name_of(source: dict) -> str:
    """包名。默认取仓库名 —— 两边同名是这个组织的约定，不单独配一遍。

    `name` 是给例外留的口子：一个仓库发出来的东西不叫仓库名时，硬按仓库名命名
    会让 `apt install` 的名字和应用自己的名字对不上。funread-web 就是这种 ——
    仓库名带 `-web` 是因为它同时是 npm 包 `@farfarfun/funread-web` 的源码，而它
    打出来的桌面客户端对用户就叫 funread。

    **能不写就不写。** 多一个映射就多一处「这个文件属于谁」要回来查的地方，
    而 pool 目录、formula 文件名、站点路径全都按这个名字走。
    """
    return source.get("name") or source["repo"].split("/")[-1]


def in_apt(source: dict) -> bool:
    """这个项目走不走 apt 那条线。

    apt = false 的项目只索引 Release，不下载 .deb；uTools 插件也不进 APT。插件发的是 .upxs，
    装法是拖进 uTools 窗口，apt 里根本没有它这个东西：收 release 的时候不用去翻它的
    附件，装机验证也不该对它 `apt-get install`（那个 job 对表里每一行都装一遍，不排
    掉就是必红）。

    判断写在这儿而不是各脚本里各写一遍：select-releases、list-packages 和站点必须是
    同一个答案，否则会出现「站点上写着能 apt install 而索引里压根没有」那种分叉。
    """
    return source.get("apt", True) is not False and "utools" not in source


def cask_assets(cask: dict, version: str) -> dict[str, str]:
    """按发布约定列出所有必需的 DMG，供生成器和站点自检共用。"""
    base = f"{cask['app']}-{version}-macos"
    if cask.get("native_arm64"):
        return {"arm64": f"{base}-native-arm64.dmg"}
    return {arch: f"{base}-{arch}.dmg" for arch in ("arm64", "amd64")}


def release_list(repo: str) -> list[dict]:
    """仓库里的正式 release，新的在前，每项是 `{"tag": ..., "date": "2026-10-16"}`。

    草稿和预发布不要：它们是给人单独试的，不该让 apt upgrade 自动装上。

    发布日期一起带出来，而不是让要用的人再按 tag 查一遍：`gh release list` 本来就
    返回这个字段，站点那边每个版本都要显示日期，逐个 `gh release view` 是同一份数据
    多花 N 次 API。
    """
    out = subprocess.run(
        [
            "gh", "release", "list", "--repo", repo, "--limit", "100",
            "--json", "tagName,isDraft,isPrerelease,publishedAt",
        ],
        capture_output=True, text=True, check=True,
    ).stdout
    rs = [r for r in json.loads(out) if not r["isDraft"] and not r["isPrerelease"]]
    # gh 按发布时间排，而我们要的是版本序——补发一个老版本的 patch 之后两者会分叉。
    rs.sort(key=lambda r: ver(r["tagName"]), reverse=True)
    return [{"tag": r["tagName"], "date": (r["publishedAt"] or "")[:10]} for r in rs]


def releases(repo: str) -> list[str]:
    """仓库里的正式 release tag，新的在前。"""
    return [r["tag"] for r in release_list(repo)]


def sums(path: Path) -> dict[str, str]:
    """读 SHA256SUMS。二进制模式的行是 `hash *name`，把那个星号去掉。"""
    out = {}
    for line in path.read_text().splitlines():
        parts = line.split()
        if len(parts) == 2 and len(parts[0]) == 64:
            out[parts[1].lstrip("*")] = parts[0]
    return out


def fetch_sums(repo: str, tag: str, into: Path) -> dict[str, str]:
    """下这次 release 的 SHA256SUMS，读成 {附件名: 校验和}。下不到就是空字典。

    两个渲染器（formula 和 cask）都从这里取校验和：各项目的 SHA256SUMS 是同一步
    生成的，没有理由让它们各读一遍。
    """
    r = subprocess.run(
        [
            "gh", "release", "download", tag, "--repo", repo,
            "--pattern", "SHA256SUMS", "--dir", str(into), "--clobber",
        ],
        capture_output=True, text=True,
    )
    if r.returncode != 0:
        return {}
    return sums(into / "SHA256SUMS")


def selected(source: dict) -> list[str]:
    """这个项目该收进来的 tag，新的在前。"""
    keep = int(source.get("keep", 3))
    if keep < 1:
        raise SystemExit(f"{source['repo']}: keep 至少是 1")
    tags = releases(source["repo"])
    floor = source.get("min_version")
    if floor:
        tags = [t for t in tags if ver(t) >= ver(floor)]
    return tags[:keep]
