cask "vilauncher" do
  version "2.5.6"
  sha256 "ac4ebc1c085a07a4919788ca7e39e9ebf299c22d32469a5533e35567ded443a7"

  url "https://github.com/dazacode/vilauncher/releases/download/v#{version}/VILauncher_#{version}_universal.dmg"
  name "VILauncher"
  desc "Community launcher for VIctory-based game projects"
  homepage "https://github.com/dazacode/vilauncher"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "VILauncher.app"

  zap trash: [
    "~/Library/Application Support/VILauncher",
    "~/Library/Caches/com.viportlive.vilauncher",
    "~/Library/Saved Application State/com.viportlive.vilauncher.savedState",
    "~/Library/WebKit/com.viportlive.vilauncher",
  ]
end
