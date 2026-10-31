class DevverCli < Formula
  desc "Deploy and try your app in seconds"
  homepage "https://github.com/Devver-Inc/cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Devver-Inc/cli/releases/download/v0.1.0/devver-cli-aarch64-apple-darwin.tar.gz"
      sha256 "430ec51804377373a28268ab94721e7224e24bf5c552169b7329e3b631eb79b4"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Devver-Inc/cli/releases/download/v0.1.0/devver-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b59f7e58dccc470651275e52d7cbc8ef0d403f85e059eee1f71df4ff7b484884"
    end
  end

  def install
    bin.install "devver"
    bin.install "servers"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devver --version")
    assert_predicate bin/"servers"/version.to_s/"devver-server", :executable?
  end
end
