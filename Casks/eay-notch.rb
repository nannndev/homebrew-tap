cask "eay-notch" do
  version "0.1.0"
  sha256 "53f73a3f825ca2879d7cbdf16b035c60623e47b936046df4cc50d957cf7a65a3"

  url "https://github.com/Eay-Core/eay-notch/releases/download/v#{version}/eay-notch-v#{version}-macos-arm64.zip"
  name "eay-notch"
  desc "Notch panel for AI agents, AirDrop and clipboard history"
  homepage "https://github.com/Eay-Core/eay-notch"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "eay-notch.app"

  uninstall quit: "com.eaycorp.eay-notch"

  zap trash: "~/.config/eay-notch"

  caveats "Agents need the gateway: brew install nannndev/tap/eay-gateway"
end
