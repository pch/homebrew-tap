cask "rawmakase" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.0"
  sha256 arm:   "592b61d9a44a272772a69523069a037566d16887aacd727fbd486882b1426246",
         intel: "bb086641fbccf5987e4b58bee03c69a6a76d1cff91176567a275dcbbec540ed9"

  url "https://github.com/pch/rawmakase/releases/download/v#{version}/rawmakase-v#{version}-macos-#{arch}.dmg"
  name "RAWmakase"
  desc "Fast, non-destructive RAW photo developer"
  homepage "https://github.com/pch/rawmakase"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "RAWmakase.app"

  zap trash: "~/Library/Application Support/RAWmakase"
end
