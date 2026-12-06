cask "kagan" do
  version "0.18.0"
  sha256 "92fcc5bb1f884ea4840ee132cbfc902f3c9d9a43c3a89c83b91a42a7fe0d88f7"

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
