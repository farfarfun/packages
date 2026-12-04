class Funmirror < Formula
  desc "Parallel repository and release mirroring CLI across GitHub, Gitee, GitLab and GitCode"
  homepage "https://github.com/farfarfun/funmirror"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/funmirror/releases/download/v0.8.1/funmirror-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/funmirror/releases/download/v0.8.1/funmirror-aarch64-apple-darwin.tar.gz"
      sha256 "0e111291798e93278258a337b782ac883821047f56f74b2779ab7c651f2101d2"
    end
    on_intel do
      url "https://github.com/farfarfun/funmirror/releases/download/v0.8.1/funmirror-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/funmirror/releases/download/v0.8.1/funmirror-x86_64-apple-darwin.tar.gz"
      sha256 "8715a8e7b73b6fdb092cc62e34e002c27fac79a87536d8e2e4fc0d3c8b0380cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/funmirror/releases/download/v0.8.1/funmirror-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/funmirror/releases/download/v0.8.1/funmirror-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b30b799268ef0a091dd6d1b0ade72b74a1c65ef8f22f79f7f83e2ce9f6a35443"
    end
    on_intel do
      url "https://github.com/farfarfun/funmirror/releases/download/v0.8.1/funmirror-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/funmirror/releases/download/v0.8.1/funmirror-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d7652e72ad2427b22cc964a465d5cff8c2070140045d7b87845d071e63e1ecd5"
    end
  end

  def install
    bin.install "funmirror"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funmirror --version")
    assert_match "mirror", shell_output("#{bin}/funmirror --help")
  end
end
