class NebulaAi < Formula
  desc "CLI/TUI for the nebula.gg AI task orchestration platform"
  homepage "https://github.com/agent-labs-dev/nebula-desktop"
  url "https://app-assets.nebula.gg/cli/stable/v0.1.49/darwin-arm64/nebula-ai-v0.1.49-darwin-arm64.tar.gz"
  version "0.1.49"
  sha256 "7ca9f59197c286902cca5963adae59147a972636f1fccc148bd80a6204835671"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.49/linux-arm64/nebula-ai-v0.1.49-linux-arm64.tar.gz"
      sha256 "dff692a52936a2b8c28e448446b094bfb35dd087a657d21515f94923e167a568"
    end
    on_intel do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.49/linux-x64/nebula-ai-v0.1.49-linux-x64.tar.gz"
      sha256 "08965867fa71ffa5a1613c37e5868b06ee5cd66e65323406526007b8a424b172"
    end
  end

  def install
    bin.install "nebula-ai"
  end

  test do
    assert_match "nebula-ai", shell_output("#{bin}/nebula-ai --help")
  end
end
