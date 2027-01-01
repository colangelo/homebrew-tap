# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.5.10/rtop-0.5.10-macos-arm64.tar.gz"
  sha256 "b30f6ea3631efce4b2b6d609b7aafc4f5e292e179d817a637a106e1e1e4745d9"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.10/rtop-0.5.10-macos-x86_64.tar.gz"
      sha256 "593836ab28e8c821ab1ab18efe5d5d53ef018816321916c8eaf62ddc20880742"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.10/rtop-0.5.10-linux-arm64.tar.gz"
      sha256 "d29798fdc637058ecd3b1fce5c36c9a377e47260376d465a90134bbd9c5a34f4"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.10/rtop-0.5.10-linux-x86_64.tar.gz"
      sha256 "87055b424e0045b10167332113f3d2a431882b64c60cb3f384c2b3a9530d4ece"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
