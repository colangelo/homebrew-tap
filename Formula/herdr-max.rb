class HerdrMax < Formula
  desc "Terminal workspace manager for AI coding agents (Herdr Max, beta channel)"
  homepage "https://github.com/colangelo/herdr-max"
  version "0.26.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-aarch64"
      sha256 "fd37e1fa1e494524e6b4fc12c0a12289accefa4223af8ad2e3c10d39e1e53753"
    else
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-x86_64"
      sha256 "844b0917dd5999d676d75373c649a502e1c23e4c78912b6a4a342e3eafadf4ef"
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
