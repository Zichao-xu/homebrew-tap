class Axis < Formula
  desc "Encrypted tunnels and private mesh networking"
  homepage "https://github.com/Zichao-xu/AXIS"
  version "27"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/Zichao-xu/AXIS/releases/download/v#{version}/axis-darwin-arm64.zip"
      sha256 "1971d0a2e4e6f103d3377d00aa45c8ebd631ade0e0d01f269e090355f1f504f3"
    end

    on_intel do
      url "https://github.com/Zichao-xu/AXIS/releases/download/v#{version}/axis-darwin-amd64.zip"
      sha256 "5a98ba52f7365fee7573f3eeae8a0f4aba04b39a6f4b427febb5869444b48cbc"
    end
  end

  def install
    libexec.install "axis", "axis-tun", "lib"
    bin.install_symlink libexec/"axis"
    doc.install "TERMINAL.md", "axis.conf.example", "LICENSE-mldsa-native"
  end

  test do
    assert_match "AXIS v#{version}", shell_output("#{bin}/axis version")
    assert_match "AXIS Mesh", shell_output("#{bin}/axis mesh")
  end
end
