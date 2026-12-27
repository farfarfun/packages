class Fundeploy < Formula
  desc "Manage development toolchains, local services and package mirrors from one CLI"
  homepage "https://github.com/farfarfun/fundeploy"
  version "0.3.45"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.45/fundeploy-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.45/fundeploy-aarch64-apple-darwin.tar.gz"
      sha256 "f8e831dc7950f08473668df6ecbbd69c657b2ebd44f804025d9f102f7ef331e5"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.45/fundeploy-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.45/fundeploy-x86_64-apple-darwin.tar.gz"
      sha256 "1fda515f5134974e3473b30b03c9388bdf03bc778cd1967d1779b52dccd40c4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.45/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.45/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "add322b336f2a14d314f32b51d3334413a8f8c54a62ed5ede313582b446e733f"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.45/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.45/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bdfb488ffcb9d08a5f575460b1d8cfa98095872222bd3a6cce7441c51d869837"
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
