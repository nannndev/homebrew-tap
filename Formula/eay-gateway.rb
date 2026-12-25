# Template rendered by .github/workflows/release.yml into nannndev/homebrew-tap/Formula/eay-gateway.rb.
# 0.22.0 and @SHA_*@ are filled in from the release's SHA256SUMS.txt.
class EayGateway < Formula
  desc "Local OpenAI/Anthropic-compatible AI core runtime for your subscriptions and API keys (eay-core)"
  homepage "https://github.com/Eay-Core/eay-core"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Eay-Core/eay-core/releases/download/v#{version}/eay-gateway-aarch64-apple-darwin"
      sha256 "42e58fd9d619c8815f968de0642a5b9cb4f469790091b7f94d5340d72c63c6fd"
    end
    on_intel do
      url "https://github.com/Eay-Core/eay-core/releases/download/v#{version}/eay-gateway-x86_64-apple-darwin"
      sha256 "18766816ee4cadec9ad2fdbfc9a604ffd0b5678fe27a9db9af6f2a3ef8c55013"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Eay-Core/eay-core/releases/download/v#{version}/eay-gateway-x86_64-unknown-linux-gnu"
      sha256 "47ae0d04812231d6a05711d9f3097f8a89ac18025dc7e2be375669e1987de317"
    end
  end

  def install
    bin.install Dir["eay-gateway-*"].first => "eay-gateway"
  end

  service do
    run [opt_bin/"eay-gateway", "--wait"]
    keep_alive successful_exit: false
    log_path var/"log/eay-gateway.log"
    error_log_path var/"log/eay-gateway.log"
  end

  def caveats
    <<~EOS
      Start now and at login:
        brew services start eay-gateway
      or, without Homebrew managing it:
        eay-gateway service install

      Then point your tools at http://127.0.0.1:20129 (OpenAI base URL: /v1).
      Desktop & web client: https://github.com/nannndev/eay-workspace
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eay-gateway --version")
  end
end
