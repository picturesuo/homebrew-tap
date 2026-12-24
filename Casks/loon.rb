cask "loon" do
  version "0.1.1,566"
  sha256 "1eea1c08094048faafa15729575857fcc8bd4aa5c800815ff8345c417b17eb51"

  url "https://github.com/picturesuo/loon/releases/download/v#{version.csv.first}/Loon-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Loon"
  desc "Browser with spaces, a sidebar and Arc import"
  homepage "https://github.com/picturesuo/loon"

  auto_updates true

  livecheck do
    skip "Updated by Loon's release script"
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  preflight_steps do
    if ::MacOS.full_version < "15.4"
      run "/bin/sh", args: ["-c", "echo Loon requires macOS 15.4 or later. >&2; exit 1"]
    end
  end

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

  caveats "Loon requires macOS 15.4 or later."
end
