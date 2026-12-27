# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.5.1/rtop-0.5.1-macos-arm64.tar.gz"
  sha256 "3c7829b7707b2660b7a859c56939fb54a98828179920010eb420c781b40f7ce7"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.1/rtop-0.5.1-macos-x86_64.tar.gz"
      sha256 "571255991106506ed53e38e38b2acba9f083fae531e585d271037d3f2d03a4c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.1/rtop-0.5.1-linux-arm64.tar.gz"
      sha256 "0df5e7260260614ad874500f7be133e0fe373be8e6a5d835b2ee41eeb2447ef9"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.1/rtop-0.5.1-linux-x86_64.tar.gz"
      sha256 "b4c5b57f39b59eb22f29a38c07949a71975164bf394d64189f221fb37c15b81b"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
