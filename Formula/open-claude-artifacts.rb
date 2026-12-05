class OpenClaudeArtifacts < Formula
  include Language::Python::Virtualenv

  desc "CLI and agent skills to create, render and sync Claude Artifacts"
  homepage "https://github.com/maxritter/open-claude-artifacts"
  url "https://github.com/maxritter/open-claude-artifacts/releases/download/v2.0.0/open-claude-artifacts.tar.gz"
  sha256 "3b0cbcf328584c20f8bd23122c53b432502f8320f3d4de8cd1e2bbb5a8202427"
  # Source-available: personal and internal use only, no redistribution.
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  # `open-claude-artifacts install` runs the skills CLI through npx.
  depends_on "node"
  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      Add the skills to your coding agents and sign in:
        open-claude-artifacts install
        open-claude-artifacts login
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/open-claude-artifacts --version").strip
    skills = JSON.parse(shell_output("#{bin}/open-claude-artifacts skills --json"))
    assert_includes skills["skills"], "open-claude-artifacts"
  end
end
