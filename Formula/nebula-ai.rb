class NebulaAi < Formula
  desc "CLI/TUI for the nebula.gg AI task orchestration platform"
  homepage "https://github.com/agent-labs-dev/nebula-desktop"
  url "https://app-assets.nebula.gg/cli/stable/v0.1.53/darwin-arm64/nebula-ai-v0.1.53-darwin-arm64.tar.gz"
  version "0.1.53"
  sha256 "241aea02ac84bf134966d7cdcb68b97bbc4a3ccc22e6f27264f230564653cd70"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.53/linux-arm64/nebula-ai-v0.1.53-linux-arm64.tar.gz"
      sha256 "51b99bf30afb2af71dfba710ba8bc53d357b6bcf1419dcaf750412a1ebd69600"
    end
    on_intel do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.53/linux-x64/nebula-ai-v0.1.53-linux-x64.tar.gz"
      sha256 "2e4650533d75a57f22f370ad6811548514df17a11e2b4451adfcb78d904d1f9e"
    end
  end

  def install
    bin.install "nebula-ai"
  end

  test do
    assert_match "nebula-ai", shell_output("#{bin}/nebula-ai --help")
  end
end
