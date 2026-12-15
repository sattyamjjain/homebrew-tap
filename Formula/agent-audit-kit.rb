# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.7. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.7/agent-audit-kit_0.7.7_darwin_arm64.tar.gz"
      sha256 "ddc1845920f497b714253b1bfd55d00854f6b0ac65ff797a8acaf251f986b4a0"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.7/agent-audit-kit_0.7.7_darwin_amd64.tar.gz"
      sha256 "54d4b3bf1bd8b4bb09081eb6af1117e27bd8da823abae27ce06b2319857a0285"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.7/agent-audit-kit_0.7.7_linux_arm64.tar.gz"
      sha256 "4b2f856765ecf20a4ec9e85d8206918b97987b649d3181e02e44751e3fb8f0e7"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.7/agent-audit-kit_0.7.7_linux_amd64.tar.gz"
      sha256 "8856aa9a63fef62a691a907d66934a8b5508eee6b3f27522ac4f9af6e45a511c"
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
