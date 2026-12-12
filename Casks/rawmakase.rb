cask "rawmakase" do
  arch arm: "arm64", intel: "x86_64"

  version "0.13.0"
  sha256 arm:   "8361f4a4171a9d3c25a1650ec2aa28f959df13b7680d0c3f95f32bfb83ba9372",
         intel: "3b277a5eef86d12baf3eae51207bb6a7b32af1c6bacb95c3bd4b18c37f09019e"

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
