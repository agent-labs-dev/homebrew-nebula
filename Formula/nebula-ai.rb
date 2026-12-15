class NebulaAi < Formula
  desc "CLI/TUI for the nebula.gg AI task orchestration platform"
  homepage "https://github.com/agent-labs-dev/nebula-desktop"
  url "https://app-assets.nebula.gg/cli/stable/v0.1.52/darwin-arm64/nebula-ai-v0.1.52-darwin-arm64.tar.gz"
  version "0.1.52"
  sha256 "1bb3b3c457e2d0fd80997879ec7633e634ce9d801f47e201ecd3309c08e2e515"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.52/linux-arm64/nebula-ai-v0.1.52-linux-arm64.tar.gz"
      sha256 "e992e5ad9ed020018140826ff19245f20245638cee5f708cec0ca1ea663472fd"
    end
    on_intel do
      url "https://app-assets.nebula.gg/cli/stable/v0.1.52/linux-x64/nebula-ai-v0.1.52-linux-x64.tar.gz"
      sha256 "fad43285e927ad8f928f800c0487b26856a850ff553f79b3e8254f9d474ad0d9"
    end
  end

  def install
    bin.install "nebula-ai"
  end

  test do
    assert_match "nebula-ai", shell_output("#{bin}/nebula-ai --help")
  end
end
