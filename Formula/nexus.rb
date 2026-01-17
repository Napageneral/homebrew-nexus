class Nexus < Formula
  desc "WhatsApp gateway CLI (Baileys web) with Pi RPC agent"
  homepage "https://github.com/Napageneral/nexus"
  url "https://registry.npmjs.org/@intent-systems/nexus/-/nexus-2026.1.5-3.tgz"
  sha256 "d1350316c1e99df485125ba02ebca8133b62892a095995fb27063bc22f485554"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    system "npm", "install", "--production", *std_npm_args(prefix: libexec)
    bin.install_symlink libexec/"bin/nexus" => "nexus"
  end

  test do
    system "#{bin}/nexus", "--version"
  end
end
