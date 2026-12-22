cask "gezhe-studio" do
  arch arm: "aarch64"

  version "0.0.33"
  sha256 arm: "ba8c6a6bb389210a4de44dc2b9c66d22b13ea09cc56ced76a6b7564480e4d549"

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
