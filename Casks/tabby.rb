cask "tabby" do
  version "0.1.0"
  sha256 "f701b978edb31273a1145aba634f79ca2cc8a1160dc6f94ea5d553b0bb0c1d61"

  url "https://github.com/huysonny/Tabby/releases/download/v#{version}/Tabby-#{version}.zip"
  name "Tabby"
  desc "Window switcher with previews, clipboard history, smooth scroll and a notch with Claude Code"
  homepage "https://github.com/huysonny/Tabby"

  depends_on macos: ">= :sonoma"

  app "Tabby.app"

  # App chưa được Apple notarize: bỏ nhãn quarantine để macOS không chặn khi mở
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Tabby.app"]
  end

  uninstall quit: "com.thanhhuy.ghosttab"

  zap trash: [
    "~/Library/Application Support/Tabby",
    "~/Library/Preferences/com.thanhhuy.ghosttab.plist",
  ]
end
