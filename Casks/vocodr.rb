cask "vocodr" do
  version "0.2.2"
  sha256 "461d114d7985ddb0e2217bb4f438cae3c297f27c79ef2fae567e53723b0146ba"

  url "https://github.com/kagan-sh/vocodr/releases/download/v#{version}/Vocodr_#{version}_arm64.dmg"
  name "Vocodr"
  desc "Voice driver for your agents"
  homepage "https://vocodr.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe
  depends_on arch: :arm64

  auto_updates true

  app "Vocodr.app"
  binary "#{appdir}/Vocodr.app/Contents/Helpers/vocodr"
end
