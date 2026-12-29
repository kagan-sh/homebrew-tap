cask "kagan" do
  version "0.33.0"
  sha256 "5782af5b7f2bd7b15da3ac638431fb501f31d8cec7998ab8c4e6e6b33b46f8b4"

  url "https://github.com/kagan-sh/kagan/releases/download/v#{version}/kagan_#{version}_universal.dmg"
  name "kagan"
  desc "Desktop app for coding with agents"
  homepage "https://kagan.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "kagan.app"
  binary "#{appdir}/kagan.app/Contents/MacOS/kg"
end
