# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.18. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.18/agent-audit-kit_0.7.18_darwin_arm64.tar.gz"
      sha256 "3e76eac994aa2786ac06b639da93900c34f37e018274d136ee6ddf8e102aaf1c"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.18/agent-audit-kit_0.7.18_darwin_amd64.tar.gz"
      sha256 "69ee00b223bf5c8a9a9b901f8e3004ee4a1644bdbf4f4ed5e7cb3bd6171291ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.18/agent-audit-kit_0.7.18_linux_arm64.tar.gz"
      sha256 "8264ce131c06fc69b1f7515f5b761e0c985a9a1eeba1138684ea71b60b73d393"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.18/agent-audit-kit_0.7.18_linux_amd64.tar.gz"
      sha256 "363997d75b92b9e7d2b0974b965bcf8ae5d32478d8c4384db20a3601f5ffb5eb"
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
