cask "kagan" do
  version "0.27.2"
  sha256 "65cc29244bf7ae4b5d2ccc246763d61b4e8cf4315a5f27ae9b78d7c92aabf595"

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
