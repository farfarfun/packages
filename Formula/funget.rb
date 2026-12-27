class Funget < Formula
  desc "HTTP file transfer tool with ranged concurrency and resume"
  homepage "https://github.com/farfarfun/funget"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/funget/releases/download/v1.5.0/funget-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/funget/releases/download/v1.5.0/funget-aarch64-apple-darwin.tar.gz"
      sha256 "a157dbcaf787ca78e8467eb5dfb6c452116c36ad495ed9e97b54b5bf0cd286ed"
    end
    on_intel do
      url "https://github.com/farfarfun/funget/releases/download/v1.5.0/funget-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/funget/releases/download/v1.5.0/funget-x86_64-apple-darwin.tar.gz"
      sha256 "02af87488644f798992260d6f6f19d2f271b08fe9125c26028a681e8bfca8f3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/funget/releases/download/v1.5.0/funget-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/funget/releases/download/v1.5.0/funget-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7236419e9a7a776d842903da20c725368069d5a4de6ac35e5f3a716bcb55b8b9"
    end
    on_intel do
      url "https://github.com/farfarfun/funget/releases/download/v1.5.0/funget-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/funget/releases/download/v1.5.0/funget-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b8541cc53b75bb446945d85cffea7ac1ba91481241012bb271cbc7d4e8ccf659"
    end
  end

  def install
    bin.install "funget"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funget --version")
    assert_match "download", shell_output("#{bin}/funget --help")
  end
end
