cask "eay-notch" do
  version "0.6.1"
  sha256 "dc229ac3e8fc0c83a8e5cc1a357c2e5c0f6146f8513c3ea95f91ebb54ac4dbd3"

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
