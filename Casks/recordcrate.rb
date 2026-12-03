cask "recordcrate" do
  version "1.0.1"
  sha256 "d614288645b4647644f1c3c7e22d6e445a38fed614ceaaf60f53dce4c9a70d83"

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
