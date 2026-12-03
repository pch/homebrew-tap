cask "rawmakase" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.0"
  sha256 arm:   "5ff63086e05e7b8d3a36560f91fec63d5cf95f44a31c6be7072d5115be24bfdb",
         intel: "bbae48360109a82554f580bb30a89d560bf7e77f281cbe71500d92485ca0de9d"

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
