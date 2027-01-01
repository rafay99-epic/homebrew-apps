class Envpilot < Formula
  desc "Sync and manage environment variables from the terminal"
  homepage "https://www.envpilot.dev"
  version "1.26.1"
  license "UNLICENSED"

  on_macos do
    on_arm do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.26.1/envpilot-darwin-arm64.tar.gz"
      sha256 "b0f0d000c96d85855564422d83502df24cd05a98df2fad287f753f21d6aa7c15"
    end
    on_intel do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.26.1/envpilot-darwin-x64.tar.gz"
      sha256 "0f483651258aa68db1b86af2a05967c081fa142a1cd5283508331074570a3704"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.26.1/envpilot-linux-arm64.tar.gz"
      sha256 "f3947f4f9b34a314d1c55210c879f144cb4a531d9d1076bf4b5326c3cb2b83ad"
    end
    on_intel do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.26.1/envpilot-linux-x64.tar.gz"
      sha256 "ad01309f2e3f8e3cb15011904c948f95dad0c5184d0590adc9d11394833fda26"
    end
  end

  def install
    bin.install "envpilot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/envpilot --version")
  end
end
