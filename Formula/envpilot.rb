class Envpilot < Formula
  desc "Sync and manage environment variables from the terminal"
  homepage "https://www.envpilot.dev"
  version "1.27.0"
  license "UNLICENSED"

  on_macos do
    on_arm do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.27.0/envpilot-darwin-arm64.tar.gz"
      sha256 "8028f80da0cbd687773af6121eff9de9b2276896d478c51f379cf2793772f9f1"
    end
    on_intel do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.27.0/envpilot-darwin-x64.tar.gz"
      sha256 "a3165e8fa7ad375c8cfa859ef3c9e08a2c5bf39489b81eed44da494e36b96ab9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.27.0/envpilot-linux-arm64.tar.gz"
      sha256 "30dcc18788b0dc5265e5d8f480c210ef4d91b5534e56b18ab7cca60e8e64a657"
    end
    on_intel do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.27.0/envpilot-linux-x64.tar.gz"
      sha256 "fddf2a96fa570d44cba3421cccbd23172e7f38633f6e1b6e2544423597e287c5"
    end
  end

  def install
    bin.install "envpilot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/envpilot --version")
  end
end
