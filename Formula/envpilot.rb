class Envpilot < Formula
  desc "Sync and manage environment variables from the terminal"
  homepage "https://www.envpilot.dev"
  url "https://registry.npmjs.org/@envpilot/cli/-/cli-1.25.0.tgz"
  version "1.25.0"
  sha256 "71a2616badb6e5681836df810fbb196d07368c4cb8a140d257dbee2db68b631e"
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
