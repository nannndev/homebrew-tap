cask "eay-notch" do
  version "0.6.0"
  sha256 "c4e44ac86759b0175905ed478423bb1d8d7e0be86e5f9e3f87252145f9aa2686"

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
