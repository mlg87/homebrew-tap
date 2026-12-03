cask "clusage-menubar" do
  version "0.10.0"
  sha256 "f6ab5f800899ce8dcfac814a3503fd0f0cff4f64907c4834985679d94d0d36a5"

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
