class Fundeploy < Formula
  desc "Manage development toolchains, local services and package mirrors from one CLI"
  homepage "https://github.com/farfarfun/fundeploy"
  version "0.3.46"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.46/fundeploy-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.46/fundeploy-aarch64-apple-darwin.tar.gz"
      sha256 "b8197c9022773c2ab9d461876087aed8b46d287b6cba7d0f8617f91279b7cb98"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.46/fundeploy-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.46/fundeploy-x86_64-apple-darwin.tar.gz"
      sha256 "9020df73a0bfd8867f108e4c43b7f9fb7498e315c826ec3c35fcb6b70fd12f7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.46/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.46/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f9036500088443ba1d254d0e680a3794a18747eb74521b017ab4c24142b98486"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.46/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.46/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "371297cb916fdf2b62ba0fc8280f4b61f0ec82cbba00b141512a74cf178ce030"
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
