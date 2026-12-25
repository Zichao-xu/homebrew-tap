class Xtrim < Formula
  desc "Connect your devices with encrypted tunnels and private mesh networking"
  homepage "https://github.com/Zichao-xu/Xtrim"
  version "57"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/Zichao-xu/Xtrim/releases/download/v#{version}/xtrim-darwin-arm64.zip"
      sha256 "a6dffaae1d1faf5e7ae10561396c036ee86a2b7a074743a7668ee5678a3d8b33"
    end

    on_intel do
      url "https://github.com/Zichao-xu/Xtrim/releases/download/v#{version}/xtrim-darwin-amd64.zip"
      sha256 "250c118898202eac8b702405904be65033ac2ca9250a216f68a8824d4eba8e76"
    end
  end

  def install
    libexec.install "xtrim", "xtrim-mesh", "axis"
    bin.install_symlink libexec/"xtrim"
    doc.install "TERMINAL.md", "MANAGED.md", "axis.conf.example", "NOTICE", "LICENSE-mldsa-native", "notices"
  end

  test do
    assert_match "Xtrim #{version}", shell_output("#{bin}/xtrim version")
    assert_match "xtrim mesh", shell_output("#{bin}/xtrim mesh")
  end
end
