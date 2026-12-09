class HerdrBeta < Formula
  desc "The old herdr-beta command, now a link to herdr-max"
  homepage "https://github.com/colangelo/herdr-max"
  version "0.16.22"
  license "AGPL-3.0-or-later"

  depends_on arch: :arm64

  on_macos do
    url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-aarch64"
    sha256 "69b9bc58055f643d6d563bf874f5f0173ee68ffaf76c00f4a3ae9d7e58842049"
  end

  depends_on "herdr-max"

  def install
    # An absolute link into opt, not install_symlink: that one resolves opt to the
    # versioned keg, which a later `brew upgrade herdr-max` alone would delete.
    bin.mkpath
    (bin/"herdr-beta").make_symlink Formula["herdr-max"].opt_bin/"herdr-max"
  end

  def caveats
    <<~EOS
      herdr-beta is a link to herdr-max; this formula only keeps the
      command working. Use herdr-max, and drop this one when nothing
      calls herdr-beta any more:

        brew uninstall herdr-beta
    EOS
  end

  test do
    assert_match "herdr-max #{version}", shell_output("#{bin}/herdr-beta --version")
  end
end
