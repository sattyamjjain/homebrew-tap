# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.11. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.11/agent-audit-kit_0.7.11_darwin_arm64.tar.gz"
      sha256 "d15e3b7358ac0c9127199b65dc29376bd72985ca98a2533fcbf25e0946658447"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.11/agent-audit-kit_0.7.11_darwin_amd64.tar.gz"
      sha256 "2387da85263689573f4f7f581cd8e4f22645207c8a7181621239613c0345e5af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.11/agent-audit-kit_0.7.11_linux_arm64.tar.gz"
      sha256 "d3c1488a086c0ac036b0602d0b176b95d55f816887fc389ac15975c27290fe45"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.11/agent-audit-kit_0.7.11_linux_amd64.tar.gz"
      sha256 "bc3aaaee1f825707af7128919c1fc18b2110758272cbaa69a9faa35c391dce63"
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
