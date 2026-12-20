# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.13. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.13/agent-audit-kit_0.7.13_darwin_arm64.tar.gz"
      sha256 "31b448eb283bb6129e7fa3630394c2262c9cf4d226a9e694cd235bc19ddfb0f9"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.13/agent-audit-kit_0.7.13_darwin_amd64.tar.gz"
      sha256 "483461670c9880473786a10fb68cf16c271200ccbf91894dab3ae0795919a274"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.13/agent-audit-kit_0.7.13_linux_arm64.tar.gz"
      sha256 "34b8a4fcc002bb574ec5496bb011f72a75f814eca24dd40b8f0c456d84b3b37d"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.13/agent-audit-kit_0.7.13_linux_amd64.tar.gz"
      sha256 "66faa2277fc141842b63d95387b54b9b84a743e8b8bf66555c583e2b2fc8bfe0"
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
