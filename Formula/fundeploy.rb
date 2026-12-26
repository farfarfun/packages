class Fundeploy < Formula
  desc "Manage development toolchains, local services and package mirrors from one CLI"
  homepage "https://github.com/farfarfun/fundeploy"
  version "0.3.43"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.43/fundeploy-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.43/fundeploy-aarch64-apple-darwin.tar.gz"
      sha256 "77e3c4f308ed099ce768976a917833961f53c2b4b549a69dd8657aa981fbfabd"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.43/fundeploy-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.43/fundeploy-x86_64-apple-darwin.tar.gz"
      sha256 "7b39c8cbd734cca8ba248e67963b7306b261f3b470407aaffcd64e8c75078e85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.43/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.43/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2c7fd02ab209789d38e3d7d8030087c8a77fefb809b0bfd1094c23dc93ab1454"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.43/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.43/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "25e6f64f4d91012a6391026e558db01e5d7077b6edf4ee6389b778138b55f881"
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
