class HerdrCore < Formula
  # A string literal in livecheck trips FormulaAudit/LivecheckUrlSymbol: with
  # every stable url inside on_* blocks, the cop compares this url to itself.
  MANIFEST_URL = "https://releases.herdr.dev/core/latest.json".freeze

  desc "Run programs and coding agents in terminals that stay alive"
  homepage "https://herdr.dev"
  version "0.1.23"
  license "Apache-2.0"

  livecheck do
    url MANIFEST_URL
    strategy :json do |json|
      json["version"]
    end
  end

  on_macos do
    on_arm do
      url "https://releases.herdr.dev/core/0.1.23/herdr-core-macos-aarch64.tar.gz"
      sha256 "42627cb9328d181b80aaa82f64e4f404fd7df12f9f8c723269d7208d5ea76d09"
    end
    on_intel do
      url "https://releases.herdr.dev/core/0.1.23/herdr-core-macos-x86_64.tar.gz"
      sha256 "e0fb56a1ed6209bfff082ad78344e2b5847fbe3122db55df355d5bbb4c2a8e33"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.herdr.dev/core/0.1.23/herdr-core-linux-aarch64.tar.gz"
      sha256 "7ea2d4a3ed1d5b8b93331f72666aabf6e219dc73c1791a84ab4ff4a6ef93483d"
    end
    on_intel do
      url "https://releases.herdr.dev/core/0.1.23/herdr-core-linux-x86_64.tar.gz"
      sha256 "c2779a183d8dae5183e08a3492b7fcb24e95d5da26386428365a884a9c02066d"
    end
  end

  def install
    if OS.mac?
      # Upstream's installer runs the core from its signed bundle, so macOS
      # privacy grants attach to "Herdr Core", not to each launching terminal.
      libexec.install "Herdr Core.app"
      bin.install_symlink libexec/"Herdr Core.app/Contents/MacOS/herdr-core"
    else
      bin.install "herdr-core"
    end
    bin.install_symlink "herdr-core" => "hc"
  end

  test do
    assert_match "hc #{version}", shell_output("#{bin}/hc --version")
    assert_match "terminals that stay alive", shell_output("#{bin}/herdr-core --help")
  end
end
