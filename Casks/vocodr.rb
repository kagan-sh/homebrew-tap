cask "vocodr" do
  version "0.4.0"
  sha256 "fb57eb809719520beaa531380bee7bae9058219ed8dd292722a6f1ce6fc3fdc7"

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
