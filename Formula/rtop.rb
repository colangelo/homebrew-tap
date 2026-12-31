# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.5.9/rtop-0.5.9-macos-arm64.tar.gz"
  sha256 "a650d6e2a0d6c0d9b1de9c9936a3ef94f30e393abde60ef41d0d7abc451d434f"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.9/rtop-0.5.9-macos-x86_64.tar.gz"
      sha256 "556720f2c882fd0f06e992a87af10c1d8e2dd688259563afbdf56229e496b854"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.9/rtop-0.5.9-linux-arm64.tar.gz"
      sha256 "165f5d31657bc2b50619c436b76fe9b0dcae1178e21b42607b9d03fe0061b37e"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.9/rtop-0.5.9-linux-x86_64.tar.gz"
      sha256 "4a894ac942da86d24f5d72fd2cb6be9ea717df42fad0ff77904982279ed6c648"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
