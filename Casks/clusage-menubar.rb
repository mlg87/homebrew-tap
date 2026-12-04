cask "clusage-menubar" do
  version "0.12.1"
  sha256 "c12de72a0b3be579556d2b18dabbc1621a0ec755b2bed12900488ccb129dc5cc"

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
