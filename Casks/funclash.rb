cask "funclash" do
  version "3.0.27"
  sha256 "dd292c3243a9564317a5130c099bf2e94d6d5d348281d1a595521a63a528cdd5"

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
