cask "centfox" do
  version "0.1.8"
  sha256 :no_check

  url "https://dl.centfox.aicentos.com/app/Centfox-#{version}-mac.zip"
  name "Centfox"
  desc "Desktop AI agent client by Aicentos"
  homepage "https://centfox.aicentos.com"

  app "Centfox.app"

  zap trash: [
    "~/.centfox",
  ]
end
