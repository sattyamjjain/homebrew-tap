# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.9. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.9/agent-audit-kit_0.7.9_darwin_arm64.tar.gz"
      sha256 "50178019d91f7567a63e51becadb3e5f9aea7ba1a34886a48ebcb28655b0cc99"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.9/agent-audit-kit_0.7.9_darwin_amd64.tar.gz"
      sha256 "497997e5bcfdc740c1d30017d51d6b04c1fee94abb251b5483d20d138c8e9b65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.9/agent-audit-kit_0.7.9_linux_arm64.tar.gz"
      sha256 "c76eea6196a72b893335602322ceb0d8956c278ad6e3f0f789c106881cbadd14"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.9/agent-audit-kit_0.7.9_linux_amd64.tar.gz"
      sha256 "0325f4538eaeee60e787488814e39bf3cf071a873d64de169e79ac052eca19a7"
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
