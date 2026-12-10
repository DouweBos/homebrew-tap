cask "argus" do
  version "0.90.0"
  sha256 "4f87e13632cac333a74729867f779fa0a5e22ab281db9ad25f9f025f062416d5"

  url "https://github.com/DouweBos/Argus/releases/download/v#{version}/Argus-#{version}-arm64.dmg"
  name "Argus"
  desc "Agentic IDE for front-end development"
  homepage "https://argus.houwert.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Argus.app"

  zap trash: [
    "~/Library/Caches/dev.houwert.argus",
    "~/Library/HTTPStorages/dev.houwert.argus",
    "~/Library/HTTPStorages/dev.houwert.argus.binarycookies",
    "~/Library/Preferences/dev.houwert.argus.plist",
    "~/Library/Saved Application State/dev.houwert.argus.savedState",
    "~/Library/WebKit/dev.houwert.argus",
  ]
end
