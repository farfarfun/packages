cask "funclash" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.26"
  sha256 arm:   "7680c439d3a289f482a5502b4c908ba26f36f847f1a4899e97026f1a5f31b668",
         intel: "73e8cc6e5587a2178e90b9488f8f0daf39b464790fb4472b59ccc0d4ecd1072d"

  url "https://github.com/farfarfun/funclash/releases/download/v#{version}/FunClash-#{version}-macos-#{arch}.dmg"
  name "FunClash"
  desc "Multi-platform proxy client based on mihomo (Clash.Meta)"
  homepage "https://github.com/farfarfun/funclash"

  depends_on macos: :monterey

  app "FunClash.app"

  zap trash: [
    "~/Library/Application Support/com.farfarfun.funclash",
    "~/Library/Caches/com.farfarfun.funclash",
    "~/Library/Preferences/com.farfarfun.funclash.plist",
    "~/Library/Saved Application State/com.farfarfun.funclash.savedState",
  ]
end
