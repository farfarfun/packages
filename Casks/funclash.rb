cask "funclash" do
  version "3.0.26"
  sha256 "718ec19958cd784ae754947a6410264c3119e443af9eac67d6c3834f1d38706e"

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
