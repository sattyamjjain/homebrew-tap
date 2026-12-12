# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.4. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.4/agent-audit-kit_0.7.4_darwin_arm64.tar.gz"
      sha256 "2ff7cc50eb290dbc2cbd8cab87920def4311ddae4fbfc8ce80ee687f8f93371e"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.4/agent-audit-kit_0.7.4_darwin_amd64.tar.gz"
      sha256 "8c23ab82218415ac3122bb6bc77bbdb378780080018613c285bc1827f4c0c2c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.4/agent-audit-kit_0.7.4_linux_arm64.tar.gz"
      sha256 "04e2e6f0939f82a5ebd33ebcf23323daa3d43ffe8fd3edd07faa5b5da95a039b"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.4/agent-audit-kit_0.7.4_linux_amd64.tar.gz"
      sha256 "b64942bdbb27a27290a20293640e0dbe92be2c720d1c470a6decb06dd71870e0"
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
