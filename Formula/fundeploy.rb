class Fundeploy < Formula
  desc "Manage development toolchains, local services and package mirrors from one CLI"
  homepage "https://github.com/farfarfun/fundeploy"
  version "0.3.38"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.38/fundeploy-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.38/fundeploy-aarch64-apple-darwin.tar.gz"
      sha256 "bd39f6930b07facba90c0bdac4fcb341af5d8da25315ffc11515041b9e2c170d"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.38/fundeploy-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.38/fundeploy-x86_64-apple-darwin.tar.gz"
      sha256 "c376e598464e9ff2a4f802b517078f12ab3cab9e32ced7cab320a2fd1e8101bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.38/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.38/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2aeecf948e27ccf9dead8d9fe8bce505e71160a5978018d4173224ac24dbb4db"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.38/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.38/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "50000be489048ad096a6d0f949b6e670336f7454f71bc2830a977090a3eda313"
    end
  end

  def install
    bin.install "fundeploy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fundeploy --version")
    assert_match "\u670d\u52a1", shell_output("#{bin}/fundeploy list")
  end
end
