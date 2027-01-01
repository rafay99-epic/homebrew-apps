class Envpilot < Formula
  desc "Sync and manage environment variables from the terminal"
  homepage "https://www.envpilot.dev"
  version "1.27.1"
  license "UNLICENSED"

  on_macos do
    on_arm do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.27.1/envpilot-darwin-arm64.tar.gz"
      sha256 "d13ce569117b7fea955a9d4bb715cdadd7f4b9df1d7a8bde7149f84a3932ac88"
    end
    on_intel do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.27.1/envpilot-darwin-x64.tar.gz"
      sha256 "9304bf37cad05fc49a307bf64fda1a89d67e30307b852776fbc47b7a3f4c4a31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.27.1/envpilot-linux-arm64.tar.gz"
      sha256 "3faadceac6bc0623429e1bc9d77a453330a69f303062b8923456f91bf16dadb1"
    end
    on_intel do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.27.1/envpilot-linux-x64.tar.gz"
      sha256 "11cb61e069e8d5e99cee3f0c15d766034a905c0c601365942134a7862ecb9bf8"
    end
  end

  def install
    bin.install "envpilot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/envpilot --version")
  end
end
