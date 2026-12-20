class Envpilot < Formula
  desc "Sync and manage environment variables from the terminal"
  homepage "https://www.envpilot.dev"
  url "https://registry.npmjs.org/@envpilot/cli/-/cli-1.23.3.tgz"
  version "1.23.3"
  sha256 "2a9b633794ba287c399094b764b32771984cc959cdc6fb659da38bef4a19064e"
  license "UNLICENSED"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/envpilot"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/envpilot --version")
  end
end
