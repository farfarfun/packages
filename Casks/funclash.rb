cask "funclash" do
  version "3.0.28"
  sha256 "8c842df4b694e391d79bc2d793f6f55fe44e7ea00a18ac95bacb52a2f5b55703"

  url "https://github.com/farfarfun/funclash/releases/download/v#{version}/FunClash-#{version}-macos-native-arm64.dmg"
  name "FunClash"
  desc "Multi-platform proxy client powered by FunRoute"
  homepage "https://github.com/farfarfun/funclash"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "FunClash.app"

  zap trash: [
    "~/Library/Application Support/com.farfarfun.funclash",
    "~/Library/Caches/com.farfarfun.funclash",
    "~/Library/Preferences/com.farfarfun.funclash.plist",
    "~/Library/Saved Application State/com.farfarfun.funclash.savedState",
  ]
end
