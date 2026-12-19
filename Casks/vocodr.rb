cask "vocodr" do
  version "0.1.2"
  sha256 "78904b4079b54e6b8f1e0a8934f58266aa2dd28699a0eb278ecd8c457c6c9bae"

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

  auto_updates true

  app "Vocodr.app"
  binary "#{appdir}/Vocodr.app/Contents/Helpers/vocodr"
end
