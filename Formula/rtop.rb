# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.5.2/rtop-0.5.2-macos-arm64.tar.gz"
  sha256 "d9c7df28e3261ea6c9509e3ff38c03afa85445e00dbdd970aa7d3286b0d3ff7d"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.2/rtop-0.5.2-macos-x86_64.tar.gz"
      sha256 "63a6fde94e9cfed8efe53416026c4a83ba2588ffd01f0467cb17870f9a298d8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.2/rtop-0.5.2-linux-arm64.tar.gz"
      sha256 "82d1fad039452e0ae3bcb08fe70ebaaaacc54ab98903619d83ff272fb915d793"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.2/rtop-0.5.2-linux-x86_64.tar.gz"
      sha256 "471546d55a3163ea7468a988b5140edb1c1fa7764410ea4d881b5ea66482e520"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
