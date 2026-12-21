cask "vocodr" do
  version "0.2.3"
  sha256 "85d9cea317f9f7d2480511f5362cd959b8816c6c62677c32cbaf07d40f09e9bf"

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
