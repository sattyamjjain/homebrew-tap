# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.14. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.14/agent-audit-kit_0.7.14_darwin_arm64.tar.gz"
      sha256 "9136f639c8ddc673261f95616596a0df13ac3636f1c2f146543245f0d3812fcf"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.14/agent-audit-kit_0.7.14_darwin_amd64.tar.gz"
      sha256 "ba31b94289823cc2c5bc040c67bd62b85b0ca80a8f53026f47db12d4cd41974d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.14/agent-audit-kit_0.7.14_linux_arm64.tar.gz"
      sha256 "92c9a629c64e7b0e13dab1b6379217015971cce399874aca76a8ae7fb43a8e53"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.14/agent-audit-kit_0.7.14_linux_amd64.tar.gz"
      sha256 "d2ce4a0398bdee876c7d567081f57a8e9d1f126ae15bef26fe25e3a04f5bb01a"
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
