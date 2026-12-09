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
      url "https://github.com/vercel-labs/fx/releases/download/v0.0.19/fx-macos-aarch64.tar.gz"
      sha256 "851a53a0c1a9028bb63a4ecd15ba96c5e97bda91e239e3a7995a33a7f112fcb0"
    end
    on_intel do
      url "https://github.com/vercel-labs/fx/releases/download/v0.0.19/fx-macos-x86_64.tar.gz"
      sha256 "7bea67e3908d9c0ad7b1802529cb548e033ebbd16af4c102cc233ccb7f8cecc3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vercel-labs/fx/releases/download/v0.0.19/fx-linux-aarch64.tar.gz"
      sha256 "0781ca3ff5e343daa8a19d0f4e608dccdb16f34bd107444ecb06ae22284981d7"
    end
    on_intel do
      url "https://github.com/vercel-labs/fx/releases/download/v0.0.19/fx-linux-x86_64.tar.gz"
      sha256 "dd581d9b359150843351428a43fb69bd7837fc94598059c3b4878a638a264cc6"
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
