class Hp < Formula
  desc "Prettyping-style HTTP(S) latency monitor"
  homepage "https://github.com/colangelo/HittyPing"
  version "0.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colangelo/HittyPing/releases/download/v#{version}/hp-darwin-arm64"
      sha256 "7063e45265e371ab23d0ed560e92ce36c19ac2c527949dcfcd68d87f80358568"
    else
      url "https://github.com/colangelo/HittyPing/releases/download/v#{version}/hp-darwin-amd64"
      sha256 "f5f5ce3757edc0c150e12cb5a5bb91378a14b64d4e8fd9196b0cb28e76f8e6f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/colangelo/HittyPing/releases/download/v#{version}/hp-linux-arm64"
      sha256 "b2f74fcd5cf0cce9703be0f8dbe7543ef54d4fb8af6ba48ccaf21d924b090dcf"
    else
      url "https://github.com/colangelo/HittyPing/releases/download/v#{version}/hp-linux-amd64"
      sha256 "6379f9fb5a6b182dde6ce8f0f740e7b234313bec13f6ec24b38f5d1113487fe3"
    end
  end

  def install
    binary = Dir["hp-*"].first || "hp"
    bin.install binary => "hp"
  end

  test do
    assert_match "hp (hittyping)", shell_output("#{bin}/hp --version")
  end
end
