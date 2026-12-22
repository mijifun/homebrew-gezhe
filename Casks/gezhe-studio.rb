cask "gezhe-studio" do
  arch arm: "aarch64"

  version "0.0.32"
  sha256 arm: "3d1e6d1b7b4d0a61f3ff463295182254bc5ace60f9398288b3068264a09892b3"

  url "https://releases.gezhe.fun/releases/download/v#{version}/GezheStudio_#{version}_#{arch}.dmg"
  name "GezheStudio"
  desc "Desktop client for Gezhe.fun, an AI music creation platform"
  homepage "https://gezhe.fun/"

  # The app updates itself; `brew upgrade` leaves it alone.
  auto_updates true

  # Not notarized (no Apple Developer ID): the first launch needs the one-time "Open Anyway"
  # in System Settings > Privacy & Security, like the .dmg from the site.
  app "GezheStudio.app"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"
end
