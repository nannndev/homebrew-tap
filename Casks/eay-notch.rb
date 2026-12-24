cask "eay-notch" do
  version "0.4.0"
  sha256 "144ad8681f188e2626cfeba475ac8efa862c3334a5f216c0d2ec538fd67584be"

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
