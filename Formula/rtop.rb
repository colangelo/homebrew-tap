# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.5.3/rtop-0.5.3-macos-arm64.tar.gz"
  sha256 "275d78b4784af3cbb260d51c758b8610afc16c7703e0b684f8ef29ee29e90451"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.3/rtop-0.5.3-macos-x86_64.tar.gz"
      sha256 "4dfb7e66d87c2456aea00fd8c41bb7e3dabdab72b0bc7736f211d9a0e7a0becc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.3/rtop-0.5.3-linux-arm64.tar.gz"
      sha256 "29e48d8c6368ce2425e7c6c77641445f0a8d78ff3cb1ceba94130617e1a38a4f"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.3/rtop-0.5.3-linux-x86_64.tar.gz"
      sha256 "fb4aa5452b93141682e8b457933eaec1712e37d742af448d42ad4ab92cdb6410"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
