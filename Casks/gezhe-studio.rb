cask "gezhe-studio" do
  arch arm: "aarch64"

  version "0.0.24"
  sha256 arm: "b7027aada2f44510532ab178f27af2bbc8fd7235c49c80bb3f3f043d99370994"

  url "https://releases.gezhe.fun/releases/download/v#{version}/GezheStudio_#{version}_#{arch}.dmg",
      verified: "releases.gezhe.fun/releases/download/"
  name "GezheStudio"
  desc "Desktop client for Gezhe.fun, an AI music creation platform"
  homepage "https://gezhe.fun/"

  # No Apple Developer ID certificate, so Gatekeeper would refuse the app with
  # "Apple could not verify…" on first launch.
  quarantine false

  # The app updates itself; `brew upgrade` leaves it alone.
  auto_updates true

  app "GezheStudio.app"

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"
end
