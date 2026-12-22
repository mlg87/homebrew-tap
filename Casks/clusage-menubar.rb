cask "clusage-menubar" do
  version "0.13.0"
  sha256 "c3043e38d11f7506ea02c9bb6b619624c40e0953f37355ad9b81e40c41f84211"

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
