# Homebrew cask for AltSpaces. scripts/release.sh fills in the version and
# checksum and writes dist/altspaces.rb, which goes in the tap repository
# (homebrew-tap, next to this one on GitHub) as Casks/altspaces.rb.
cask "altspaces" do
  version "0.1.1"
  sha256 "fa09fa481ef88916cdc4736431fe193e039ec77f397072025ed76d635b9596df"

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
