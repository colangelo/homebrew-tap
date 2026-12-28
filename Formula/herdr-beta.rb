class HerdrBeta < Formula
  desc "The old herdr-beta command, now a link to herdr-max"
  homepage "https://github.com/colangelo/herdr-max"
  version "0.35.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-aarch64"
      sha256 "bdfe2f95226657f67fc31b3be5458585bb45802a455862bb305ea374aa6d0431"
    else
      url "https://github.com/colangelo/herdr-max/releases/download/beta/herdr-macos-x86_64"
      sha256 "72264c0c21ae99ea1f93146b3dd22f04915ed391449d246fbc446d9abfa6b084"
    end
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
