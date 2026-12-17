# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.8. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.8/agent-audit-kit_0.7.8_darwin_arm64.tar.gz"
      sha256 "97c9d2eed6e0c398c4c493dae3a13d653ce4429e562d139c4dea53d55b305672"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.8/agent-audit-kit_0.7.8_darwin_amd64.tar.gz"
      sha256 "d927ec03d876391591a39100ed3b6a55316c5f646a0c90a717281d67b2a7094f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.8/agent-audit-kit_0.7.8_linux_arm64.tar.gz"
      sha256 "4fefb66aefaa7cae518b431fd9503d988881a21358689e760871e73406ff0e1d"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.8/agent-audit-kit_0.7.8_linux_amd64.tar.gz"
      sha256 "5ecacc70b06b710eba7887f1294e7ef4d279999970eb3c935d568e96e01d3d7c"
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
