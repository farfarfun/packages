class Funbuild < Formula
  desc "One-command release pipeline for Python, frontend, Flutter and Rust repos"
  homepage "https://github.com/farfarfun/funbuild"
  version "1.6.110"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/funbuild/releases/download/v1.6.110/funbuild-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/funbuild/releases/download/v1.6.110/funbuild-aarch64-apple-darwin.tar.gz"
      sha256 "4d0fb8eaf1d6ac86f4c985da95cfe75c0b68e517f7ecd418c57d5bdc09b1485d"
    end
    on_intel do
      url "https://github.com/farfarfun/funbuild/releases/download/v1.6.110/funbuild-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/funbuild/releases/download/v1.6.110/funbuild-x86_64-apple-darwin.tar.gz"
      sha256 "4d6fe296375d86ce429f8f5cc9cffe12bd2e8e37d2ef94e5a55a6d452967ed23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/funbuild/releases/download/v1.6.110/funbuild-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/funbuild/releases/download/v1.6.110/funbuild-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a868cfb7a189445b867675de5ba5046201e71bca8a98b8fc310156d9ab67b6c4"
    end
    on_intel do
      url "https://github.com/farfarfun/funbuild/releases/download/v1.6.110/funbuild-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/funbuild/releases/download/v1.6.110/funbuild-x86_64-unknown-linux-musl.tar.gz"
      sha256 "806235ee3b928b15ed9baf026676f4861646f7e77068f624e222f2f40ab4d6cf"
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
