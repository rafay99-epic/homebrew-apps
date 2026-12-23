cask "sqlpilot" do
  version "0.5"
  sha256 "7941222824810ecd0b5294e55b6309948c82b61a4887c6640db18a69bacfc1a1"

  url "https://github.com/rafay99-epic/sqlpilot/releases/download/v#{version}/SQLPilot.dmg"
  name "SQLPilot"
  desc "Local SQL Server for .NET coursework, with an SSMS-style editor"
  homepage "https://github.com/rafay99-epic/sqlpilot"

  # Pinned version + checksum. SQLPilot's release CI rewrites both on every
  # release (.github/scripts/bump-cask.sh), so nobody hand-edits a sha256.
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "SQLPilot.app"

  zap trash: [
    "~/Library/Logs/SQLPilot",
    "~/Library/Preferences/com.syntaxlabtechnology.sqlpilot.plist",
    "~/Library/Saved Application State/com.syntaxlabtechnology.sqlpilot.savedState",
  ]
end
