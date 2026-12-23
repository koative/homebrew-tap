cask "bucketdeck" do
  version "0.4.0"
  sha256 "7194145d798b5485c7d1ccae2291eb3cdd0f15385264666eb49fe5a788ceccc3"

  url "https://github.com/koative/bucketdeck/releases/download/v#{version}/Bucketdeck-macOS.dmg"
  name "Bucketdeck"
  desc "Native S3 browser"
  homepage "https://bucketdeck.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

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
