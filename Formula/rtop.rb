# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.3.1/rtop-0.3.1-macos-arm64.tar.gz"
  sha256 "d0e2674260bdfadb219c4de9b7b0a65bb9ee386bdf24408fc61ebffd872861c5"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.3.1/rtop-0.3.1-linux-arm64.tar.gz"
      sha256 "8f0cce2271a2c74c14ef35db1ca9f85ac8ca6e44e073b4c1d668177788cda3f9"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.3.1/rtop-0.3.1-linux-x86_64.tar.gz"
      sha256 "23380c3c9869de987831479c9e2773b5fa0d8a96f078e6e73ab3bb291c93168a"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
