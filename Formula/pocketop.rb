class Pocketop < Formula
  desc "System monitor with history, alerts and a terminal interface"
  homepage "https://github.com/pixelactstudio/pocketop"
  version "0.2.0"
  license "GPL-3.0-only"

  download = "https://github.com/pixelactstudio/pocketop/releases/download/v#{version}/pocketop"
  on_macos do
    on_arm do
      url "#{download}-aarch64-apple-darwin.tar.gz"
      sha256 "7922350810a93d24bb672886ec81eb3081ebe7fd57af4c07ea18eb33b70c1f89"
    end
    on_intel do
      url "#{download}-x86_64-apple-darwin.tar.gz"
      sha256 "c2b17b6320e40cb190bcbdbd218e872d13ff4cb6eec5a5964e90ba1b6455e913"
    end
  end
  on_linux do
    on_arm do
      url "#{download}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "330fc528c5a2f4a07b3d10df44b260c655d530ab02e51054eb0855eceed2c1af"
    end
    on_intel do
      url "#{download}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf4379bfb472f2851424c8a5b9ed969befc3733c969e33c018b938bb90ceb568"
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
