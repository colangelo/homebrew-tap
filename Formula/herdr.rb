class Herdr < Formula
  desc "The herdr command, a link to herdr-max"
  homepage "https://github.com/colangelo/herdr-max"
  version "0.26.8"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-aarch64"
      sha256 "5d2cd46947f3d9dad93f562211e4af20e2d0d2f2e0781d35d27bf9d43aa736ab"
    else
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-x86_64"
      sha256 "10f72bbecedbb2ca253938cd97d083dbb41091bef811c4bb4521e2d5ece6e47c"
    end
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
