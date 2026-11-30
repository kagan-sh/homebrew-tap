cask "kagan" do
  version "0.16.1"
  sha256 "2a18af9f6d25b2d225f2d270a7db1f8fd1cc5fc3cd0e62cc93d2e8ac6dc8c89a"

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
