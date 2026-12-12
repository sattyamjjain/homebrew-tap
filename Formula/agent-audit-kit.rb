# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.3. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.3/agent-audit-kit_0.7.3_darwin_arm64.tar.gz"
      sha256 "4c29e884e0bf1df7a4a8fdd63df55b046067bf0df3aec77e72d52b97d581e361"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.3/agent-audit-kit_0.7.3_darwin_amd64.tar.gz"
      sha256 "8607d945967799c0304c6470c5793d3a85f4674ebd83956a03b4b234d5777140"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.3/agent-audit-kit_0.7.3_linux_arm64.tar.gz"
      sha256 "d1c52c9b48be563e72e3c047a79c8b93ba59aa1d80c336cefd348d6803aaccb6"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.3/agent-audit-kit_0.7.3_linux_amd64.tar.gz"
      sha256 "c72a8b79858eb9ad9233baa858b2761dbc298909dbb56007543dd293212a9de0"
    end
  end

  # The archive is PyInstaller's one-directory build: `aak` finds Python and the
  # packages in `_internal/` beside it, so the whole directory goes to libexec
  # and bin gets links, never a copy of `aak` alone.
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"aak", libexec/"agent-audit-kit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aak --version")
    assert_match version.to_s, shell_output("#{bin}/agent-audit-kit --version")
  end
end
