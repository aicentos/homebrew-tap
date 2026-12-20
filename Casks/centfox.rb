cask "centfox" do
  version "0.1.13"
  sha256 :no_check

  url "https://dl.centfox.aicentos.com/app/Centfox-#{version}-mac.zip"
  name "Centfox"
  desc "Desktop AI agent client by Aicentos"
  homepage "https://centfox.aicentos.com"

  livecheck do
    url "https://dl.centfox.aicentos.com/app/latest-mac.yml"
    regex(/^version:\s*(\d+(?:\.\d+)+)$/i)
  end

  app "Centfox.app"

  caveats <<~EOS
    Centfox builds are not code-signed yet. On first launch, right-click
    Centfox.app and choose Open, or allow it in System Settings >
    Privacy & Security.
  EOS

  zap trash: [
    "~/.centfox",
  ]
end
