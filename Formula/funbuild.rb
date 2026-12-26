class Funbuild < Formula
  desc "One-command release pipeline for Python, frontend, Flutter and Rust repos"
  homepage "https://github.com/farfarfun/funbuild"
  version "1.6.111"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/funbuild/releases/download/v1.6.111/funbuild-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/funbuild/releases/download/v1.6.111/funbuild-aarch64-apple-darwin.tar.gz"
      sha256 "369d1640eb2d2d919b5967c97464d2f0aeef99ea71ea7bf347bb9bda6e8fd5d5"
    end
    on_intel do
      url "https://github.com/farfarfun/funbuild/releases/download/v1.6.111/funbuild-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/funbuild/releases/download/v1.6.111/funbuild-x86_64-apple-darwin.tar.gz"
      sha256 "dbd8bf61963a00b32bd110d3b30c9beba1e2e505b0ab3a52d4b2b836e3fa89ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/funbuild/releases/download/v1.6.111/funbuild-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/funbuild/releases/download/v1.6.111/funbuild-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2b68c56b615d4576e0994388cd4153d4c45dc833ae4122115c82bab1789ef089"
    end
    on_intel do
      url "https://github.com/farfarfun/funbuild/releases/download/v1.6.111/funbuild-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/funbuild/releases/download/v1.6.111/funbuild-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c82f4bab8bc3cbc661f0fdbf3092e58a2f9ba4f3aae3c64b100afea825af3ec1"
    end
  end

  def install
    bin.install "funbuild"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funbuild --version")
    assert_match "build", shell_output("#{bin}/funbuild --help")
  end
end
