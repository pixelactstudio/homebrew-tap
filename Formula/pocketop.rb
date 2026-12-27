class Pocketop < Formula
  desc "System monitor with history, alerts and a terminal interface"
  homepage "https://github.com/pixelactstudio/pocketop"
  version "0.1.0"
  license "GPL-3.0-only"

  download = "https://github.com/pixelactstudio/pocketop/releases/download/v#{version}/pocketop"
  on_macos do
    on_arm do
      url "#{download}-aarch64-apple-darwin.tar.gz"
      sha256 "f6988de571c5b7cbc851df7549ac777b610d4d5b0f9893380ba3d95641ffbb37"
    end
    on_intel do
      url "#{download}-x86_64-apple-darwin.tar.gz"
      sha256 "3d6062ec320f269d5d27664161708eaea9e8539987e7fcf6ce8145e1320ec09e"
    end
  end
  on_linux do
    on_arm do
      url "#{download}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "260514141ff801d4a44a6c626f422bd85fbb9c3b1f742f57fb5fec3cde61b762"
    end
    on_intel do
      url "#{download}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19c9554a6de9c3c33edaf5d203aa928c1fc1941e182aa1daed58a9daaf5b2f16"
    end
  end

  def install
    bin.install "pocketop"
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
