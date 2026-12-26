class Fundeploy < Formula
  desc "Manage development toolchains, local services and package mirrors from one CLI"
  homepage "https://github.com/farfarfun/fundeploy"
  version "0.3.44"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.44/fundeploy-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.44/fundeploy-aarch64-apple-darwin.tar.gz"
      sha256 "1377c8faff93ea42136416e1a1210c84e7aa402c10f4283158022225f0753b2b"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.44/fundeploy-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.44/fundeploy-x86_64-apple-darwin.tar.gz"
      sha256 "fa9f259e6181fd580cc3fd23135a1133d9a6a5cf67600009033c767695b44571"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.44/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.44/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7da61df62a2c5955fc7bb4293c93ba810e56c69f3a061a6952279d6330f98c96"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.44/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.44/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a49133aa93e921d771013f36d149cf96b0a2e47dbf743e1a1338a979495616e2"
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
