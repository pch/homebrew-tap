cask "rawmakase" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.0"
  sha256 arm:   "f65e4f4bbe7c405696e6e04ca88b2486874ec964de72327be15216bcbf8d6337",
         intel: "5bbc24cbcb50d667f2bd324604ec2cfc46dadea235ecee54ea14a13f54cdd988"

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
