cask "vocodr" do
  version "0.1.0"
  sha256 "4c9c7c0879b4d5cccd70e77fbd60888326936a25456d11807df9a2ef9130f9be"

  url "https://github.com/kagan-sh/vocodr/releases/download/v#{version}/Vocodr_#{version}_arm64.dmg"
  name "Vocodr"
  desc "Voice driver for your agents"
  homepage "https://vocodr.kagan.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "Vocodr.app"
  binary "#{appdir}/Vocodr.app/Contents/Helpers/vocodr"
end
