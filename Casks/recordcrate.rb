cask "recordcrate" do
  version "1.1.0"
  sha256 "3d341a5de2f77a5c97134f3d447072d509f1994775ca00d5f25dad00aa063bb3"

  url "https://github.com/0x5b62656e5d/Recordcrate/releases/download/v#{version}/Recordcrate.zip"
  name "Recordcrate"
  desc "Native database client"
  homepage "https://github.com/0x5b62656e5d/Recordcrate"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Recordcrate.app"

  uninstall quit: "com.benkou.Recordcrate"

  zap trash: [
    "~/Library/Application Support/Recordcrate",
    "~/Library/Caches/com.benkou.Recordcrate",
    "~/Library/HTTPStorages/com.benkou.Recordcrate",
    "~/Library/Preferences/com.benkou.Recordcrate.plist",
    "~/Library/Saved Application State/com.benkou.Recordcrate.savedState",
  ]
end
