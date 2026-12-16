class NebulaAi < Formula
  desc "CLI/TUI for the nebula.gg AI task orchestration platform"
  homepage "https://github.com/agent-labs-dev/nebula-desktop"
  url "https://app-assets.nebula.gg/cli/stable/v0.1.55/darwin-arm64/nebula-ai-v0.1.55-darwin-arm64.tar.gz"
  version "0.1.55"
  sha256 "6a305b47b11fc68e8d2aee53adb4c3da8536a1ddeec1c1f6ba41ff3e0f50f007"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.55/linux-arm64/nebula-ai-v0.1.55-linux-arm64.tar.gz"
      sha256 "76711c83eb6089c750eab0f17c538eeaab911b89c67027a4ce37f4ea7a276212"
    end
    on_intel do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.55/linux-x64/nebula-ai-v0.1.55-linux-x64.tar.gz"
      sha256 "599762fa2e97b04867b1fa38e341a8a8c4fc2c17af36e481a190203a7012a1d5"
    end
  end

  def install
    bin.install "nebula-ai"
  end

  test do
    assert_match "nebula-ai", shell_output("#{bin}/nebula-ai --help")
  end
end
