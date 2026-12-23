cask "eay-notch" do
  version "0.3.0"
  sha256 "32299098a5f147196f05b75a5e12eb0c28cb5c380bfaaddb77e0d8a7d534f3e9"

  url "https://github.com/Eay-Core/eay-notch/releases/download/v#{version}/eay-notch-v#{version}-macos-arm64.zip"
  name "eay-notch"
  desc "Notch panel for AI agents, AirDrop and clipboard history"
  homepage "https://github.com/Eay-Core/eay-notch"

  depends_on arch: :arm64
  depends_on formula: "nannndev/tap/eay-gateway"
  depends_on macos: :ventura

  app "eay-notch.app"

  uninstall quit: "com.eaycorp.eay-notch"

  zap trash: "~/.config/eay-notch"
end
