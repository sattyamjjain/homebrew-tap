# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.19. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.19"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.19/agent-audit-kit_0.7.19_darwin_arm64.tar.gz"
      sha256 "15b012e8cdc3d1c7d2365ee8b54f76f59513c6195d0cf839c257cc364de94f81"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.19/agent-audit-kit_0.7.19_darwin_amd64.tar.gz"
      sha256 "c957b7e40a11cebae3a38df00ceaff7e285b23161c5106633f4e512b8de16e6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.19/agent-audit-kit_0.7.19_linux_arm64.tar.gz"
      sha256 "ad414fef2b11c5a86ee51d82707f8c44415e80daee7b1d82364b5db38f3485c8"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.19/agent-audit-kit_0.7.19_linux_amd64.tar.gz"
      sha256 "2d47285e6ce61ff765167af6c0cf453d0f3942c5a08a7442b62ae98aa5611eec"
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
