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
      url "https://github.com/vercel-labs/fx/releases/download/v0.0.20/fx-macos-aarch64.tar.gz"
      sha256 "b0a2a869349ddbbefd6d1002e2a80f14ee89ab9e9d4c310a400fbd6a23260b65"
    end
    on_intel do
      url "https://github.com/vercel-labs/fx/releases/download/v0.0.20/fx-macos-x86_64.tar.gz"
      sha256 "d79075bcc168e15dcb79463dd4b067e1202809f927507f36f980a57962f76ec6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vercel-labs/fx/releases/download/v0.0.20/fx-linux-aarch64.tar.gz"
      sha256 "cbe0e41a57e031d841f333a83ca18acc3dd0a33943ecbe91a428420a6adb72c8"
    end
    on_intel do
      url "https://github.com/vercel-labs/fx/releases/download/v0.0.20/fx-linux-x86_64.tar.gz"
      sha256 "20bd61ac3d0558344d540f114d05088fc9f9f4cfeacfed394e785c9ac5af684a"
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
