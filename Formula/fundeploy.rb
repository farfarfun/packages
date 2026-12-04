class Fundeploy < Formula
  desc "Manage development toolchains, local services and package mirrors from one CLI"
  homepage "https://github.com/farfarfun/fundeploy"
  version "0.3.39"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.39/fundeploy-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.39/fundeploy-aarch64-apple-darwin.tar.gz"
      sha256 "c278174ce68c9b829554d8837dd8db1b2f311f94601d82593fb76f944d78ebae"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.39/fundeploy-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.39/fundeploy-x86_64-apple-darwin.tar.gz"
      sha256 "d1375e452f2e8c759cd33c7250cdea5e4964dc62810fd866cc1d7ba0bfdd81c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.39/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.39/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4ac5d135892e4f19afbcd24a4c23a4c43549648e77c294e9249fd4d834d93a1a"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.39/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.39/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "71f94e52fbd164aa2740c7aeff3c311f0503ff7bb75351746752aac4e9b59535"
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
