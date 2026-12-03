cask "recordcrate" do
  version "1.0.0"
  sha256 "ce3be025269ed01f3c24d066e8fd33dbdc9b1f3a69df09f0e69aaf520cf14cf2"

  url "https://github.com/0x5b62656e5d/Recordcrate/releases/download/v#{version}/Recordcrate.zip"
  name "Recordcrate"
  desc "Native database client"
  homepage "https://github.com/0x5b62656e5d/Recordcrate"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :golden_gate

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
