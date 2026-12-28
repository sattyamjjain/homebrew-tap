# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.17. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.17/agent-audit-kit_0.7.17_darwin_arm64.tar.gz"
      sha256 "aaeca48705300caa002cab18df29a15cd192e82b4fe8983bf6d62aadb89b1b87"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.17/agent-audit-kit_0.7.17_darwin_amd64.tar.gz"
      sha256 "b9abed926ec70ecb4875a825ddb8ff2f0e0549e4f8fc1181b01d3551f506326f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.17/agent-audit-kit_0.7.17_linux_arm64.tar.gz"
      sha256 "643a21e623048b676a70a673c14072f7d1883cf6017ebba2e8b197261c4bec1a"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.17/agent-audit-kit_0.7.17_linux_amd64.tar.gz"
      sha256 "3b75d40408675359b519dc8827f877c9e96b970c9f3ce4df56c838ee751610ea"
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
