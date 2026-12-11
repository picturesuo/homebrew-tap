cask "loon" do
  version "0.1.0,475"
  sha256 "89bb102f54d5f36403ab0ef53f62f285ea5025aa25b317a32b8117695270a39b"

  url "https://github.com/picturesuo/loon/releases/download/v#{version.csv.first}/Loon-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Loon"
  desc "Browser with spaces, a sidebar and Arc import"
  homepage "https://github.com/picturesuo/loon"

  livecheck do
    skip "Updated by Loon's release script"
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Loon.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/Loon.app"], must_succeed: false
  end

  uninstall quit: "io.github.picturesuo.loon"

  zap trash: [
    "~/Library/Application Support/Loon",
    "~/Library/Caches/io.github.picturesuo.loon",
    "~/Library/HTTPStorages/io.github.picturesuo.loon",
    "~/Library/Preferences/io.github.picturesuo.loon.plist",
    "~/Library/Saved Application State/io.github.picturesuo.loon.savedState",
    "~/Library/WebKit/io.github.picturesuo.loon",
  ]
end
