class NebulaAi < Formula
  desc "CLI/TUI for the nebula.gg AI task orchestration platform"
  homepage "https://github.com/agent-labs-dev/nebula-desktop"
  url "https://app-assets.nebula.gg/cli/stable/v0.1.54/darwin-arm64/nebula-ai-v0.1.54-darwin-arm64.tar.gz"
  version "0.1.54"
  sha256 "2d3e71cbaa6a7e7d8e8141764b9485bee1584e68a7922d0d64243d55bf07d717"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.54/linux-arm64/nebula-ai-v0.1.54-linux-arm64.tar.gz"
      sha256 "d8064d0e846f2f81727754b0a0df6264ebcd36309bb3256f96f858816019c7c2"
    end
    on_intel do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.54/linux-x64/nebula-ai-v0.1.54-linux-x64.tar.gz"
      sha256 "5a5dfc02875c5ebf7235b0990f7e6b0a80e4c47497aab06125a8e0ab45509b4d"
    end
  end

  def install
    bin.install "nebula-ai"
  end

  test do
    assert_match "nebula-ai", shell_output("#{bin}/nebula-ai --help")
  end
end
