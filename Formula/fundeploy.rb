class Fundeploy < Formula
  desc "Manage development toolchains, local services and package mirrors from one CLI"
  homepage "https://github.com/farfarfun/fundeploy"
  version "0.3.40"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.40/fundeploy-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.40/fundeploy-aarch64-apple-darwin.tar.gz"
      sha256 "c76a018b199dca98442e2ee536da494b006ddbfaa5416dff2b75c1ca36cfa713"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.40/fundeploy-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.40/fundeploy-x86_64-apple-darwin.tar.gz"
      sha256 "1a3bcb67b87cb5cdfa073b01bec1174ae791083e7db668f6b91e66feb3607ae1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.40/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.40/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "68f823bce7df9b7a2e8f29e66d316da8c528eba5b52b11904dfa32e7237a6e99"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.40/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.40/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "28877846606d3c8b3894653bc5e1b3b7982396d66b54041789c8c86287b1b487"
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
