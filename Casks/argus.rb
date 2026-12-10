cask "argus" do
  version "0.89.1"
  sha256 "af46526f562fb20ecd8437a01660a801b07d324b156971efa2b043f041f70e42"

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
