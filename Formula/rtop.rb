# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.4.4/rtop-0.4.4-macos-arm64.tar.gz"
  sha256 "bbcfbd215c563dba56cc9fe7483a4553d8962712141700f8e877096078af4020"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.4.4/rtop-0.4.4-linux-arm64.tar.gz"
      sha256 "ab49556ce5733807937c21cbd815b2d293dde5f5f7a85224a9bdd3845c9e3d3a"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.4.4/rtop-0.4.4-linux-x86_64.tar.gz"
      sha256 "4ff27b772c0874abf0846f0afda33c2f405e1c667fee20dee4b80a4b85546b27"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
