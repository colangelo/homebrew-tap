class Herdr < Formula
  desc "The herdr command, a link to herdr-max"
  homepage "https://github.com/colangelo/herdr-max"
  version "0.17.11"
  license "AGPL-3.0-or-later"

  depends_on arch: :arm64

  on_macos do
    url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-aarch64"
    sha256 "dcfd0752fdf2300c3e81573f2b4d3c5484f2fe86884fbbc6bf3858b06b3fa249"
  end

  depends_on "herdr-max"

  def install
    # An absolute link into opt, not install_symlink: that one resolves opt to the
    # versioned keg, which a later `brew upgrade herdr-max` alone would delete.
    bin.mkpath
    (bin/"herdr").make_symlink Formula["herdr-max"].opt_bin/"herdr-max"
  end

  def caveats
    <<~EOS
      herdr is a link to herdr-max; this formula only keeps the
      command working. Use herdr-max, and drop this one when nothing
      calls herdr any more:

        brew uninstall herdr
    EOS
  end

  test do
    assert_match "herdr-max #{version}", shell_output("#{bin}/herdr --version")
  end
end
