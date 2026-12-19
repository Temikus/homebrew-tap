class Fx < Formula
  desc "Tiny, open, embeddable, native coding agent"
  homepage "https://github.com/vercel-labs/fx"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/vercel-labs/fx/releases/download/v0.0.21/fx-macos-aarch64.tar.gz"
      sha256 "a1f799cb78d43198de20aa1eca492fdbcc9a291dbfa24b2a183a2f80fa81d3eb"
    end
    on_intel do
      url "https://github.com/vercel-labs/fx/releases/download/v0.0.21/fx-macos-x86_64.tar.gz"
      sha256 "5b839e25648152e8d434f834e93652a48e1c6ab0dd8be6ee838b6212f7097997"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vercel-labs/fx/releases/download/v0.0.21/fx-linux-aarch64.tar.gz"
      sha256 "4577b9ee7bdd052a4ff77301b7205ddf39fad1ad7060a1535e9a9b18ef015bfa"
    end
    on_intel do
      url "https://github.com/vercel-labs/fx/releases/download/v0.0.21/fx-linux-x86_64.tar.gz"
      sha256 "60aed37d851e524c262187e4b7a3403ed6a85581f0dbf735a1f71b01467a22b1"
    end
  end

  def install
    bin.install "fx"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/fx --version").strip
    assert_match "coding agent", shell_output("#{bin}/fx --help")
  end
end
