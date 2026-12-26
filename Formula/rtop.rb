# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.4.6/rtop-0.4.6-macos-arm64.tar.gz"
  sha256 "1c04f0488de0bbf8fe40f4aa02fa2bcaa5cf3b24965021f9b5f3441992ce326f"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.4.6/rtop-0.4.6-linux-arm64.tar.gz"
      sha256 "6b0b5d012b8abd1d08b68067981517f57e80b348d4243d0e5dbfe7945d4f899a"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.4.6/rtop-0.4.6-linux-x86_64.tar.gz"
      sha256 "6cbbaadcba5bdf36f757a67c19fed92a94fa676a257df89127f97d4fad310249"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
