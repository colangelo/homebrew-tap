class HerdrMax < Formula
  desc "Terminal workspace manager for AI coding agents (Herdr Max, beta channel)"
  homepage "https://github.com/colangelo/herdr-max"
  version "0.44.9"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-aarch64"
      sha256 "4856fb59a0289788610bcf1450c7c74cade75da884850e6e3b6b03d3a0d3768a"
    else
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-x86_64"
      sha256 "c698a0fed9c38213eb1d742dbddf5c2e31f416a0815753a30b09b3ef6557c396"
    end
  end

  def install
    binary = Dir["herdr-*"].first || "herdr"
    bin.install binary => "herdr-max"
  end

  def caveats
    <<~EOS
      herdr runs a persistent background server. To upgrade without killing
      your running panes, migrate the server onto the new binary after upgrading:

        brew upgrade herdr-max
        herdr-max server live-handoff --import-exe "#{opt_bin}/herdr-max"

      (self-update is disabled for Homebrew installs; use brew upgrade.)
      The old herdr-beta command stays as a link while the herdr-beta formula
      is installed.
    EOS
  end

  test do
    assert_match "herdr-max #{version}", shell_output("#{bin}/herdr-max --version")
  end
end
