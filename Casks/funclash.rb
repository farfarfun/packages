cask "funclash" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.23"
  sha256 arm:   "2b6a6c5c72546dd6ee6b40719ae40f554392c7859c309d39fd26dd7c7cbb1406",
         intel: "e20f1bd28a1348e28e232f64222a39df621c23fa5301f0278e5360c882b44646"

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
