# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.5.4/rtop-0.5.4-macos-arm64.tar.gz"
  sha256 "a299d89ff8d4aa5fe67da7839b4cedbbd3b64002fa70d0a3823802dd0415d8c3"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.4/rtop-0.5.4-macos-x86_64.tar.gz"
      sha256 "22ccfe21339aa5d4289162eff575f5d3168d9df12be6c5a2f603943fd554a1f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.4/rtop-0.5.4-linux-arm64.tar.gz"
      sha256 "b35632e0334a7801265241e879d033c1269ec080425cc2834512deb7becdaeb6"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.4/rtop-0.5.4-linux-x86_64.tar.gz"
      sha256 "23a147cd5d953546dcc1a0640d9cb850d83880f0de61bd121e2fd283b8b10bd3"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
