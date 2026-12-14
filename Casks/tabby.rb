cask "tabby" do
  version "0.3.0"
  sha256 "900a6699d1794545d6bcb49dc689f7cc3f585eb37b6d4d2c1f18630afb87b243"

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
