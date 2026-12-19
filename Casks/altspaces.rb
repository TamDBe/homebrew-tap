# Homebrew cask for AltSpaces. scripts/release.sh fills in the version and
# checksum and writes dist/altspaces.rb, which goes in the tap repository
# (homebrew-tap, next to this one on GitHub) as Casks/altspaces.rb.
cask "altspaces" do
  version "0.1.0"
  sha256 "7c3ad33d1db57c0bd4bb7f57746807ed76426c9d665c04d5c2ae631f7670975c"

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
