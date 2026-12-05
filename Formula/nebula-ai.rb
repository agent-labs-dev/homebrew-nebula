class NebulaAi < Formula
  desc "CLI/TUI for the nebula.gg AI task orchestration platform"
  homepage "https://github.com/agent-labs-dev/nebula-desktop"
  url "https://app-assets.nebula.gg/cli/stable/v0.1.50/darwin-arm64/nebula-ai-v0.1.50-darwin-arm64.tar.gz"
  version "0.1.50"
  sha256 "aefbf69d009d7f1a93d7924b916e28ed9e5cfc304b1a84dece27b5cab29e42a3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.50/linux-arm64/nebula-ai-v0.1.50-linux-arm64.tar.gz"
      sha256 "75ffa42d6f381680c1df1fd66630d44d2ecae89818498eb16b99294dee5260f9"
    end
    on_intel do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.50/linux-x64/nebula-ai-v0.1.50-linux-x64.tar.gz"
      sha256 "844552f033b1199d1d3b2c3c2ea2cc4b8044574fe30b69e33b54951aef67562d"
    end
  end

  def install
    bin.install "nebula-ai"
  end

  test do
    assert_match "nebula-ai", shell_output("#{bin}/nebula-ai --help")
  end
end
