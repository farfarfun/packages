cask "funclash" do
  version "3.0.30"
  sha256 "245c71af676242e8a258a01440298562e1ff84d322181a9a60aeb3bb443068e2"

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
