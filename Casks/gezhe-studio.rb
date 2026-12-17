cask "gezhe-studio" do
  arch arm: "aarch64"

  version "0.0.29"
  sha256 arm: "c6473cabd41f17c1f30fd5ea3194b67cef8828dbbb80bb953c15231483b4d293"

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
  depends_on macos: ">= :big_sur"
end
