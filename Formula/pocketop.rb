class Pocketop < Formula
  desc "System monitor with history, alerts and a terminal interface"
  homepage "https://github.com/pixelactstudio/pocketop"
  version "0.3.0"
  license "GPL-3.0-only"

  download = "https://github.com/pixelactstudio/pocketop/releases/download/v#{version}/pocketop"
  on_macos do
    on_arm do
      url "#{download}-aarch64-apple-darwin.tar.gz"
      sha256 "84a3a5f9b0dd69097ba2856a84d809f9b095005c936519962e24e72a46e693d2"
    end
    on_intel do
      url "#{download}-x86_64-apple-darwin.tar.gz"
      sha256 "48f5a0e8d51d142552acb95f95acaac2f0cd06c5efd688293b2c81d216ddc244"
    end
  end
  on_linux do
    on_arm do
      url "#{download}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "922fc1966abb22572d7085af9c87bafd50220f54dc542b38c94ebb0bc9d69c17"
    end
    on_intel do
      url "#{download}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f8eabbbf10515c69915f2ecb39e989843b095459a4525a2615b0e9d25b7002e2"
    end
  end

  def install
    bin.install "pocketop"
    bin.install_symlink "pocketop" => "pkt"
    bash_completion.install "completions/pocketop.bash" => "pocketop"
    zsh_completion.install "completions/pocketop.zsh" => "_pocketop"
    fish_completion.install "completions/pocketop.fish"
  end

  def caveats
    <<~EOS
      The interface works right away. History and alerts need the agent:
        sudo #{opt_bin}/pocketop install
      Run it again after an upgrade, and before removing the formula:
        sudo #{opt_bin}/pocketop uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pocketop --version")
  end
end
