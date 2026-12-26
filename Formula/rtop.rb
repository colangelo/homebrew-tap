# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.4.5/rtop-0.4.5-macos-arm64.tar.gz"
  sha256 "4640da7c19c153457746198df14d59939d11d9e43a84549b5fcd6d8a5fe4ec62"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.4.5/rtop-0.4.5-linux-arm64.tar.gz"
      sha256 "76018d98d2f1e1e2e0e1c52fd6604ab0ca46d3f8123207b1fbdc719e6d10ac3d"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.4.5/rtop-0.4.5-linux-x86_64.tar.gz"
      sha256 "3ff16b0c0e50098d87791204e1098dcd3641455504278ba85fd5489992c1ea9c"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
