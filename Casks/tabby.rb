cask "tabby" do
  version "0.3.3"
  sha256 "e8a76f9bc10596e606080bc0187f478482111fb63639d31a561087cc36b885d4"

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
