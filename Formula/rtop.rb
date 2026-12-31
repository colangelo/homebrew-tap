# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.5.8/rtop-0.5.8-macos-arm64.tar.gz"
  sha256 "d9c1712c947d3d669c463ce4b1575ea2fa83b24ece8beeaef5a922ea89488c7e"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.8/rtop-0.5.8-macos-x86_64.tar.gz"
      sha256 "1b5b289034f0adda58c95a3a8ec0abe8dd72b846d7cde3fc641125e74a797479"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.8/rtop-0.5.8-linux-arm64.tar.gz"
      sha256 "61b155fe625c60426a53d3a0c5e2344ae8e197a036435891edb845ad6c668bde"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.8/rtop-0.5.8-linux-x86_64.tar.gz"
      sha256 "f96fdefa6d455e9ccaafd63f99532dfa2f9557844a5764e7ecbdf4047b6f5ed7"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
