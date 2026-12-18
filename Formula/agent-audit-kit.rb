# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.10. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.10/agent-audit-kit_0.7.10_darwin_arm64.tar.gz"
      sha256 "dac8a499827dfb9fb367cfc1f864e6a37f17c4ef1c2e012498586ca001bd79e0"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.10/agent-audit-kit_0.7.10_darwin_amd64.tar.gz"
      sha256 "bdef78a04352010f47d49bd7fae5a8abe52333fe19cc162e7724196683f83da7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.10/agent-audit-kit_0.7.10_linux_arm64.tar.gz"
      sha256 "4fd330fc145dd6933b21518d5d70e9bd8ab99c3e0d4e6c7a5c6b30c2662ef823"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.10/agent-audit-kit_0.7.10_linux_amd64.tar.gz"
      sha256 "206d01a952c238e25449465e289ecf01ca050a92c7328acce92baf6e95aa47e6"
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
