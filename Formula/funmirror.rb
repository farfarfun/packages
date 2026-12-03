class Funmirror < Formula
  desc "Parallel repository and release mirroring CLI across GitHub, Gitee, GitLab and GitCode"
  homepage "https://github.com/farfarfun/funmirror"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/funmirror/releases/download/v0.8.0/funmirror-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/funmirror/releases/download/v0.8.0/funmirror-aarch64-apple-darwin.tar.gz"
      sha256 "b15f172af6b5c2cc94e45cd117463aa9ffe0c8a278be1ed5024e9b7ae0966ba1"
    end
    on_intel do
      url "https://github.com/farfarfun/funmirror/releases/download/v0.8.0/funmirror-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/funmirror/releases/download/v0.8.0/funmirror-x86_64-apple-darwin.tar.gz"
      sha256 "7771838b1e8bd482333ac398601dbff0edb32be6959b2837f7e8992be5379fdd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/funmirror/releases/download/v0.8.0/funmirror-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/funmirror/releases/download/v0.8.0/funmirror-aarch64-unknown-linux-musl.tar.gz"
      sha256 "016d86d48067b6abc65098fa9e7e32d88374d63c8d37cf08b06c291fbb286354"
    end
    on_intel do
      url "https://github.com/farfarfun/funmirror/releases/download/v0.8.0/funmirror-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/funmirror/releases/download/v0.8.0/funmirror-x86_64-unknown-linux-musl.tar.gz"
      sha256 "09e82b4758d9f35f20ba16a03fdb1ce0a5e2622d85f8134d9c4e319830d87e7a"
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
