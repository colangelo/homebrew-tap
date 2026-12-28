# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.5.5/rtop-0.5.5-macos-arm64.tar.gz"
  sha256 "7a68af03dd0cdd1bd403d81869503300a5ad855ae43633ab5ff053607d59c80a"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.5/rtop-0.5.5-macos-x86_64.tar.gz"
      sha256 "a2d863615d751ab1bf264438711cfb019224baaac781e14a45a5565f73f915ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.5/rtop-0.5.5-linux-arm64.tar.gz"
      sha256 "bf5cd17a45a7a9b33c9593cd85ef0ed9677e94f6b864b3e2a4e7dfbbde3070fc"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.5/rtop-0.5.5-linux-x86_64.tar.gz"
      sha256 "8c7ba837bdecbf6330c0ec3bff5f1b01b0d1108c3837b9d2240df71087e14c95"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
