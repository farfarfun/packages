cask "funclash" do
  version "3.0.29"
  sha256 "abb769d224a9360cf8141b44282c094d21dcb7c95d66323c69aa55da2e3af9f1"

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
