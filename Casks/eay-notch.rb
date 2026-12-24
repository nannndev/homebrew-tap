cask "eay-notch" do
  version "0.5.0"
  sha256 "5e141c1174b09c9aae806b48bca42997d73e94de1c97891e4144bd2e692a6eb0"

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
