class Envpilot < Formula
  desc "Sync and manage environment variables from the terminal"
  homepage "https://www.envpilot.dev"
  version "1.26.0"
  license "UNLICENSED"

  on_macos do
    on_arm do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.26.0/envpilot-darwin-arm64.tar.gz"
      sha256 "1a833300cbdbfa838930d0a24f559b90b55ad8646d40c7ed722841d75cf594be"
    end
    on_intel do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.26.0/envpilot-darwin-x64.tar.gz"
      sha256 "260915c9f00bca47d5c32cb2ad30efdb43435743f18735d3a6c57e416d6b97a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.26.0/envpilot-linux-arm64.tar.gz"
      sha256 "c2a98cae2a81a93a6e5f9c4e171355542c929ccda7d2ea64904081b1334d3c65"
    end
    on_intel do
      url "https://github.com/rafay99-epic/envpilot.dev/releases/download/cli-v1.26.0/envpilot-linux-x64.tar.gz"
      sha256 "619c46194ce95a35bd070ebf825fb76b1ca204946db5bbc3b6953b6f9c6800b1"
    end
  end

  def install
    bin.install "envpilot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/envpilot --version")
  end
end
