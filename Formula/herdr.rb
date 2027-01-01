class Herdr < Formula
  desc "The herdr command, a link to herdr-max"
  homepage "https://github.com/colangelo/herdr-max"
  version "0.43.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-aarch64"
      sha256 "72408e9a825dcba3b3bb82ba071c53996d2f72e49bbad327fc6e24ef0451fc6d"
    else
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-x86_64"
      sha256 "1a3f31ac4e9e335c8d8ad08d6ef11a259d434e527584d2d58a565d9c4991c5fc"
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
