cask "rawmakase" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.1"
  sha256 arm:   "123a0331c0792ca23605538d2bba15c0acf00c3aec9ad02d3429f61db0c16af0",
         intel: "52f4388c560eda26ad6a4f832ae09c75f95b495d4e045e554356ae6c325682e1"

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
