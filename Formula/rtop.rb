# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.4.3/rtop-0.4.3-macos-arm64.tar.gz"
  sha256 "8499592f157d5f395057f70359c118690ac00b638c00d1004e407c892db93967"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.4.3/rtop-0.4.3-linux-arm64.tar.gz"
      sha256 "ba32284a5c72c6664461db1932d471be68387a1d94a4266ae8f718006b7c73c2"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.4.3/rtop-0.4.3-linux-x86_64.tar.gz"
      sha256 "b66c3330c2683baccbed9567508bf9b717b00b79ea85645edb470306873fb2fe"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
