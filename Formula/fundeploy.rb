class Fundeploy < Formula
  desc "Manage development toolchains, local services and package mirrors from one CLI"
  homepage "https://github.com/farfarfun/fundeploy"
  version "0.3.37"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.37/fundeploy-aarch64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.37/fundeploy-aarch64-apple-darwin.tar.gz"
      sha256 "8e17688786672fdfd35b5472abaa5fb6c4fd31032be5f0e72aa83754bdf9b8e4"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.37/fundeploy-x86_64-apple-darwin.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.37/fundeploy-x86_64-apple-darwin.tar.gz"
      sha256 "dbc28adeadf127d832d7c1ee4252da942ae49eac7da11725336afa2e42a9a927"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.37/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.37/fundeploy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d7c17a8b7b80ee8df29c71f0db6db7a35d690fb7630f96bb57e3b184eefef690"
    end
    on_intel do
      url "https://github.com/farfarfun/fundeploy/releases/download/v0.3.37/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://gitee.com/farfarfun/fundeploy/releases/download/v0.3.37/fundeploy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4c08547bd61d3f270e7b4a0c558ff2990597bf8c14c505af14c0f7be6eeae773"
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
