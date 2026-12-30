class Fundeploy < Formula
  desc "Manage development toolchains, local services and package mirrors from one CLI"
  homepage "https://github.com/farfarfun/fundeploy"
  version "0.3.47"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.47/fundeploy-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.47/fundeploy-aarch64-apple-darwin.tar.gz"
      sha256 "402d7c4280680c2a1398ccbbc030afdc8d3672fc1c04098f12de3effefdfdfdb"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.47/fundeploy-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.47/fundeploy-x86_64-apple-darwin.tar.gz"
      sha256 "cdd485b213c2317d641d90f5c965fcec43579cbad6684efbd45ea3a160cb2d59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.47/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.47/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "65cf1aabc91c9d11675bc464d5482e40c79e7d8f03ce19a3b744ca5c609971ea"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.47/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.47/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a64a6ce04a97d8229bca883f92dc9e65c925d8e47170b49e2c4e504c8df21ef8"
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
