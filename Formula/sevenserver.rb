# Homebrew formula template for https://github.com/nannndev/homebrew-tap
# Place at: Formula/sevenserver.rb in nannndev/homebrew-tap
# (Automatically updated on release when HOMEBREW_TAP_TOKEN secret is configured.)
require "language/node"

class Sevenserver < Formula
  desc "Self-hosted dashboard for your servers: monitoring, terminal, Docker, Nginx, and AI gateway"
  homepage "https://github.com/nannndev/7server"
  url "https://github.com/nannndev/7server/releases/download/v0.9.0/nannndev-7server-0.9.0.tgz"
  sha256 "d36f95aeaa365f4900e5b5e2f81ee7bc344bbdf947e8932859027cce1233df6b"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  service do
    run [opt_bin/"7server", "--host", "127.0.0.1", "--port", "5001", "--no-open", "--no-update-check"]
    keep_alive true
    working_dir var/"sevenserver"
    log_path var/"log/sevenserver.log"
    error_log_path var/"log/sevenserver.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/7server --version")
  end
end
