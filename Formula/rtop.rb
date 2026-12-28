# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.5.6/rtop-0.5.6-macos-arm64.tar.gz"
  sha256 "abd05a7b20ab39764a0b99e8babbb06e21073cf5f9bc4d253c5f35cb80a4361a"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.6/rtop-0.5.6-macos-x86_64.tar.gz"
      sha256 "00518b65ce6a3f37e1734d64e08c8f3232adbeaa80669d4fbd0ba6921663f59f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.6/rtop-0.5.6-linux-arm64.tar.gz"
      sha256 "e67a4f51409a43f6376a5d9d644cdee3cf1ad5fad50f38fa074aa3b7180e1e7f"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.6/rtop-0.5.6-linux-x86_64.tar.gz"
      sha256 "5106a5f54bb0f56a03a828c8b9a40266c2de93e487bf4049a1a6a50e87ed5451"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
