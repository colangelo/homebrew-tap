# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.4.7/rtop-0.4.7-macos-arm64.tar.gz"
  sha256 "e6231f2382af94cdc4cdd01c011a5ba27ee7e76777bbee061c85ee6fc3194117"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.4.7/rtop-0.4.7-linux-arm64.tar.gz"
      sha256 "2708b999bfa683b92e87285194a5bbaf13231802259c12b50ce664d253a75041"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.4.7/rtop-0.4.7-linux-x86_64.tar.gz"
      sha256 "043a9e1c1f08f52ffc934467d695be107b2ee9238c64b35b9505b609a89408d7"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
