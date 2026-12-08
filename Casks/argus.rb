cask "argus" do
  version "0.86.1"
  sha256 "ca9ad31c7692fa1d49f863c68f6921083c501e04a1ab755ae22805546f83e2b5"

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
