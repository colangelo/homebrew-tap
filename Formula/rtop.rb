# typed: strict
# frozen_string_literal: true

# rtop, from the binaries of its GitHub releases
class Rtop < Formula
  desc "Resource monitor: btop++ rebuilt in Rust"
  homepage "https://github.com/colangelo/rtop"
  url "https://github.com/colangelo/rtop/releases/download/v0.4.2/rtop-0.4.2-macos-arm64.tar.gz"
  sha256 "d11c5f0d3cf6a42e68b66526a9ac3db07c1b171c26e2ea9ef58edb35357746b1"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/colangelo/rtop/releases/download/v0.4.2/rtop-0.4.2-linux-arm64.tar.gz"
      sha256 "4c6e11f93267b04f058e03f50ae09b75cc18a973a82ea5c826933e92a1116139"
    end
    on_intel do
      url "https://github.com/colangelo/rtop/releases/download/v0.4.2/rtop-0.4.2-linux-x86_64.tar.gz"
      sha256 "72e6541cc625e115e9f411ed2ec2e7793fcbce68a6ca81182dcd3748b5d3f110"
    end
  end

  def install
    bin.install "rtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtop --version")
  end
end
