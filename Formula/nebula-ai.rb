class NebulaAi < Formula
  desc "CLI/TUI for the nebula.gg AI task orchestration platform"
  homepage "https://github.com/agent-labs-dev/nebula-desktop"
  url "https://app-assets.nebula.gg/cli/stable/v0.1.51/darwin-arm64/nebula-ai-v0.1.51-darwin-arm64.tar.gz"
  version "0.1.51"
  sha256 "2039b2d0b8a4276f6a5dca99e8b3caf03315317c3fa855ab350854f075f96521"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.51/linux-arm64/nebula-ai-v0.1.51-linux-arm64.tar.gz"
      sha256 "7171576e6dd6d51e5f2ee81b06aae55c93a830c4749cb015f44d36d685b5f7d2"
    end
    on_intel do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.51/linux-x64/nebula-ai-v0.1.51-linux-x64.tar.gz"
      sha256 "7bcb05b94d1a0b4cccc3810d7f9c11c191a26d4c6646d7a341de274708890e82"
    end
  end

  def install
    bin.install "nebula-ai"
  end

  test do
    assert_match "nebula-ai", shell_output("#{bin}/nebula-ai --help")
  end
end
