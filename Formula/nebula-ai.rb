class NebulaAi < Formula
  desc "CLI/TUI for the nebula.gg AI task orchestration platform"
  homepage "https://github.com/agent-labs-dev/nebula-desktop"
  url "https://app-assets.nebula.gg/cli/stable/v0.1.48/darwin-arm64/nebula-ai-v0.1.48-darwin-arm64.tar.gz"
  version "0.1.48"
  sha256 "49ffede93f8448b10abe3940b0c1cb47e2da3b34da3ee8b94f4b476e64101712"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.48/linux-arm64/nebula-ai-v0.1.48-linux-arm64.tar.gz"
      sha256 "efd42b7560121d82b04cd9d2e984882d1a5e56c48b3e9d5ea664a134758ff809"
    end
    on_intel do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.48/linux-x64/nebula-ai-v0.1.48-linux-x64.tar.gz"
      sha256 "aa2276d3981da29096146037fbc665e7d189d7a5fd7565121221544be9e79fae"
    end
  end

  def install
    bin.install "nebula-ai"
  end

  test do
    assert_match "nebula-ai", shell_output("#{bin}/nebula-ai --help")
  end
end
