cask "peekaboo" do
  version "1.2.1"
  sha256 "231f3a79a9464e7a53fbb5ca2f430fdecdf3875224d47b42b9c0c8e3166f7749"

  url "https://github.com/0x5b62656e5d/peekaboo/releases/download/v#{version}/peekaboo.zip"
  name "peekaboo"
  desc "Hides icons and menu items in your menubar"
  homepage "https://github.com/0x5b62656e5d/peekaboo"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :golden_gate

  app "peekaboo.app"

  uninstall quit: "com.benkou.peekaboo"

  zap trash: [
    "~/Library/Application Scripts/com.benkou.peekaboo",
    "~/Library/Caches/com.benkou.peekaboo",
    "~/Library/Containers/com.benkou.peekaboo",
    "~/Library/HTTPStorages/com.benkou.peekaboo",
    "~/Library/Preferences/com.benkou.peekaboo.plist",
  ]
end
