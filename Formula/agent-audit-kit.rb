# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.15. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.15/agent-audit-kit_0.7.15_darwin_arm64.tar.gz"
      sha256 "8e5bb84b966e69682893036003ca077c58dd8cb701bf92f9a7e5b2c85dbf075f"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.15/agent-audit-kit_0.7.15_darwin_amd64.tar.gz"
      sha256 "e076a8796e38f76a77ec10974468b91843824d2106b302f59a6e99250d0dd04d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.15/agent-audit-kit_0.7.15_linux_arm64.tar.gz"
      sha256 "cd4c8c0c1e6fc8d31fa100897961ac1112e326e2f7c4d177688da3c4adbc64a4"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.15/agent-audit-kit_0.7.15_linux_amd64.tar.gz"
      sha256 "7ec4641500a9cbd66d7bed7f777233fd82048762858482f5035f9a3f5ea375e7"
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
