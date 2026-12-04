class DevverCli < Formula
  desc "Deploy and try your app in seconds"
  homepage "https://github.com/Devver-Inc/cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Devver-Inc/cli/releases/download/v0.2.0/devver-cli-aarch64-apple-darwin.tar.gz"
      sha256 "879a8ced5f7360c2f6bc6289d2472619a4ae886a9fa24dd0cbddc2e3ec0f5732"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Devver-Inc/cli/releases/download/v0.2.0/devver-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d16f308765f26f99b18e59fc44bd7117328f296bb500f540ff6fc4db4ae0b642"
    end
  end

  def install
    bin.install "devver"
    bin.install "servers"
    generate_completions_from_executable(bin/"devver", shell_parameter_format: "--completions=", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devver --version")
    assert_predicate bin/"servers"/version.to_s/"devver-server", :executable?
    assert_predicate bash_completion/"devver", :exist?
    assert_predicate zsh_completion/"_devver", :exist?
    assert_predicate fish_completion/"devver.fish", :exist?
  end
end
