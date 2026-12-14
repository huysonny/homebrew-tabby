cask "tabby" do
  version "0.3.1"
  sha256 "fb27cc733fe410de072f7389af8847feda4effc3144e90f45aae3b109583f7c3"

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
