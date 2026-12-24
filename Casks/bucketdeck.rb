cask "bucketdeck" do
  version "0.4.3"
  sha256 "9f232d0fc93f94c1895609a8f30e0f4723559f7a4220c36f92cd3c1c7f279ea3"

  url "https://github.com/koative/bucketdeck/releases/download/v#{version}/Bucketdeck-macOS.dmg"
  name "Bucketdeck"
  desc "Native S3 browser"
  homepage "https://bucketdeck.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Bucketdeck.app"

  # The app keeps its data under its earlier identifiers until a later release moves it.
  zap trash: [
    "~/Library/Application Support/OpenBucket",
    "~/Library/Caches/dev.openbucket.app",
    "~/Library/HTTPStorages/dev.openbucket.app",
    "~/Library/Preferences/dev.openbucket.app.plist",
    "~/Library/Saved Application State/dev.openbucket.app.savedState",
  ]
end
