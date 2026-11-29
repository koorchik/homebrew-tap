# Written by tool/homebrew_cask.sh in https://github.com/koorchik/vidctrl;
# do not edit by hand.
cask "vidctrl" do
  version "0.5.6"
  sha256 "39461b348b66a8c7e3c2bad8f31290e9bc8b763aab8d6659b47aae36a8caa662"

  url "https://github.com/koorchik/vidctrl/releases/download/v#{version}/vidctrl-#{version}-macos.dmg"
  name "VidCtrl"
  desc "Archive videos at a fraction of the size without losing quality"
  homepage "https://camctrl.app/vidctrl"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "VidCtrl.app"
  binary "#{appdir}/VidCtrl.app/Contents/MacOS/vidctrl-client"

  zap trash: "~/Library/Application Support/app.camctrl.vidctrl"
end
