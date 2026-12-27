class Herdr < Formula
  desc "The herdr command, a link to herdr-max"
  homepage "https://github.com/colangelo/herdr-max"
  version "0.26.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-aarch64"
      sha256 "3ce511d75e3ab6c4add362cb6349b886d92da2ac2b1025233523a5032b1037d5"
    else
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-x86_64"
      sha256 "715846603aecb15b03783c2d3521ed3b27c1b902b6d4e149479ec5924a540151"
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
