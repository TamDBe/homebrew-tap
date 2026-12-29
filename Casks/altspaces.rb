# Homebrew cask for AltSpaces. scripts/release.sh fills in the version and
# checksum and writes dist/altspaces.rb, which goes in the tap repository
# (homebrew-tap, next to this one on GitHub) as Casks/altspaces.rb.
cask "altspaces" do
  version "0.1.4"
  sha256 "eaa49c5e396295b8eb9e5f818368da4518a7f7a2bd7ed12cf5e4d6979a90b4ba"

  url "https://github.com/TamDBe/AltSpaces/releases/download/v#{version}/AltSpaces-#{version}.dmg"
  name "AltSpaces"
  desc "Menu bar app that names your Spaces"
  homepage "https://github.com/TamDBe/AltSpaces"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Sparkle updates the app itself.
  auto_updates true
  depends_on macos: ">= :sonoma"

  app "AltSpaces.app"

  uninstall quit: "app.altspaces.AltSpaces"

  zap trash: [
    "~/Library/Application Support/AltSpaces",
    "~/Library/Caches/app.altspaces.AltSpaces",
    "~/Library/HTTPStorages/app.altspaces.AltSpaces",
    "~/Library/Preferences/app.altspaces.AltSpaces.plist",
  ]
end
