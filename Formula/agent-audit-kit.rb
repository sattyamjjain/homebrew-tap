# Rendered by scripts/render_packaging.py in sattyamjjain/agent-audit-kit from
# packaging/homebrew/agent-audit-kit.rb.tmpl, for release v0.7.2. Each release
# replaces this file; change the template there, not here.
class AgentAuditKit < Formula
  desc "Security scanner for MCP-connected AI agent pipelines"
  homepage "https://github.com/sattyamjjain/agent-audit-kit"
  version "0.7.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.2/agent-audit-kit_0.7.2_darwin_arm64.tar.gz"
      sha256 "96c67665a444902b55c7c36815188278659ccf993199a1d96dc5d52fd3239213"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.2/agent-audit-kit_0.7.2_darwin_amd64.tar.gz"
      sha256 "1cfed6ae498bcfd4967a07049f06d3bb506e4064e1129725da714df5a0e2e07b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.2/agent-audit-kit_0.7.2_linux_arm64.tar.gz"
      sha256 "8ad22c94e14764a91ae5e38649c19776e95b8b4eefb81fad8c22c37c0082d4c7"
    end
    on_intel do
      url "https://github.com/sattyamjjain/agent-audit-kit/releases/download/v0.7.2/agent-audit-kit_0.7.2_linux_amd64.tar.gz"
      sha256 "18cd64937c3f0bc5eb82b27860890281fb80f19b3a19b588118fdb8fe519f49e"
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
