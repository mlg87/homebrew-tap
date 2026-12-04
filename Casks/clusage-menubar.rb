cask "clusage-menubar" do
  version "0.12.0"
  sha256 "0022e8ab2e73814a42bf7e290ba0b6b243356858b186c8e1eb53d1f3add12f34"

  url "https://github.com/mlg87/lcj/releases/download/clusage-menubar-v#{version}/ClusageMenubar-#{version}.dmg"
  name "Clusage"
  desc "Claude and Codex usage in the menu bar"
  homepage "https://github.com/mlg87/lcj/tree/main/clusage-menubar"

  livecheck do
    url :url
    regex(/^clusage-menubar-v(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "ClusageMenubar.app"

  zap trash: [
    "~/Library/Application Support/Clusage",
    "~/Library/Caches/com.mlg87.clusage-menubar",
    "~/Library/HTTPStorages/com.mlg87.clusage-menubar",
    "~/Library/Preferences/com.mlg87.clusage-menubar.plist",
  ]
end
