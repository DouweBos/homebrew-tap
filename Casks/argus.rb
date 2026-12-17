cask "argus" do
  version "0.100.0"
  sha256 "01343fee05dfdfc06a516fd3c9fac0a3d4c098fa75c0a81ca91cbc618a438226"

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
