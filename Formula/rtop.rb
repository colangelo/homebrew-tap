# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.5.7/rtop-0.5.7-macos-arm64.tar.gz"
  sha256 "c4d6653616b0c2537599f5c5f4d5f00bb35b57299c87b7008d5f75a6494f674e"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.7/rtop-0.5.7-macos-x86_64.tar.gz"
      sha256 "6ddbbd1851196fd0319708a634cb2cfc3f8aefb76bb418c29931b0802d43468c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.7/rtop-0.5.7-linux-arm64.tar.gz"
      sha256 "b6b8edd685e0aa4d22863c40e31a2bd6ee6bf919e6978573aa0640d6f058c58b"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.7/rtop-0.5.7-linux-x86_64.tar.gz"
      sha256 "b915014ddcc561bf60d0e9c3fe821c5535303ef8df3955d0a7e0fe38d48e5c6a"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
