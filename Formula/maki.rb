class Maki < Formula
  desc "AI coding agent for the terminal, extendable by neovim-like Lua plugins"
  homepage "https://maki.sh"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/tontinton/maki/releases/download/v0.8.0/maki-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "31011a4df3552b03dce1b099d1c3ec791953b3b56c66f809f8ca03cdc74511bc"
    end
    on_intel do
      url "https://github.com/tontinton/maki/releases/download/v0.8.0/maki-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "f5726721b6dd9e71f8605faeeb7cd73e26bc700311f52441ca96e58f5c277e10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tontinton/maki/releases/download/v0.8.0/maki-v0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5b8a4e1c078e2223700c11262e12fa9f90b3c4b224c91d85c51709487bd5daad"
    end
    on_intel do
      url "https://github.com/tontinton/maki/releases/download/v0.8.0/maki-v0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "94c1f514a5a948d916a294094ae78503e07733f9f3da96ed2f4584f670d94a53"
    end
  end

  def install
    bin.install "maki"
  end

  # `maki update` self-updates in place, which would desync Homebrew's records.
  def caveats
    <<~EOS
      Use `brew upgrade maki` rather than `maki update` to keep Homebrew in sync.
    EOS
  end

  test do
    assert_match "maki #{version}", shell_output("#{bin}/maki --version")
    assert_match "AI coding agent for the terminal", shell_output("#{bin}/maki --help")
  end
end
