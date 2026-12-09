cask "tabby" do
  version "0.2.0"
  sha256 "041167c9ab1678128c122fd33e5882272ed87d031a32664bf232572a009f424b"

  url "https://github.com/huysonny/Tabby/releases/download/v#{version}/Tabby-#{version}.zip"
  name "Tabby"
  desc "Window switcher, clipboard history, smooth scroll and notch with Claude Code"
  homepage "https://github.com/huysonny/Tabby"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Tabby.app"

  # Not notarized: without this Gatekeeper refuses to open it.
  postflight_steps do
    if_path_exists "{{appdir}}/Tabby.app" do
      run "/usr/bin/xattr",
          args: ["-dr", "com.apple.quarantine", "{{appdir}}/Tabby.app"]
    end
  end

  uninstall quit: "com.thanhhuy.ghosttab"

  zap trash: [
    "~/Library/Application Support/Tabby",
    "~/Library/Preferences/com.thanhhuy.ghosttab.plist",
  ]
end
