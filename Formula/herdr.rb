class Herdr < Formula
  desc "The herdr command, a link to herdr-max"
  homepage "https://github.com/colangelo/herdr-max"
  version "0.40.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-aarch64"
      sha256 "39b5ef0fe4bfa8076d00bbe32ec3c4e542b747d6ec4a299884dce12f5583e25a"
    else
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-x86_64"
      sha256 "8c91bd1c9ddaf3ccb3af26f9b3c97ca22e88feead94dc1d82cc79d5916aa8021"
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
