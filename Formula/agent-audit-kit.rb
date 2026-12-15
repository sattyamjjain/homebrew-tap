# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.6. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.6/agent-audit-kit_0.7.6_darwin_arm64.tar.gz"
      sha256 "7685bb85f74e385262a38247dd8deda464dddc27675838334b4f19a352c2dfa1"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.6/agent-audit-kit_0.7.6_darwin_amd64.tar.gz"
      sha256 "6c23178efb469baf1cd8fb556c55827827dc392ecc52e6fec5c11012aae0bfe1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.6/agent-audit-kit_0.7.6_linux_arm64.tar.gz"
      sha256 "da0e11cc249200ba54ce7eb59c647a4e48790ccda8d59521dc3b3f32f2350963"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.6/agent-audit-kit_0.7.6_linux_amd64.tar.gz"
      sha256 "f0364eab839bff73f6603975393fca9b5f465164b547fb62203208f3e4ee83d3"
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
