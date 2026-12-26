# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.5.0/rtop-0.5.0-macos-arm64.tar.gz"
  sha256 "5157a5ba0099cf95b5527db2a535d856c27936bd57ac0214857e25f46df46b73"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.0/rtop-0.5.0-linux-arm64.tar.gz"
      sha256 "7bde7d8f5a94a93de7e9fa71f4efabc1f9de4cdbb5e1874d38c50e3f6f7765ed"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.5.0/rtop-0.5.0-linux-x86_64.tar.gz"
      sha256 "588c6ad3d1f2a3173e39ec97181d1a951074fb2f9b87d61f39b26dde8ecf7151"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
