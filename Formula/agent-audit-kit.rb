# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.16. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.16/agent-audit-kit_0.7.16_darwin_arm64.tar.gz"
      sha256 "50ae673ecf1a0b0946274d5c2f1293c5b6e75ee158e4ae5eff407ec9c9652c14"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.16/agent-audit-kit_0.7.16_darwin_amd64.tar.gz"
      sha256 "f15478d8ee24e715fd1cde61feba12b1fbea2b6c5d08548e68a41495c9f79c03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.16/agent-audit-kit_0.7.16_linux_arm64.tar.gz"
      sha256 "dc03070e618a957c69e43dc57f1db8baa17927dfab3d8df4d4b76b7489924ab8"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.16/agent-audit-kit_0.7.16_linux_amd64.tar.gz"
      sha256 "746ad96082ab9e293767a08b78a931047a9cd7cb38c17422213b0660604eaa39"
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
