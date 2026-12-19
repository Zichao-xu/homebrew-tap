class Axis < Formula
  desc "Encrypted tunnels and private mesh networking"
  homepage "https://github.com/Zichao-xu/AXIS"
  version "22"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/Zichao-xu/AXIS/releases/download/v#{version}/axis-darwin-arm64.zip"
      sha256 "e19073f2c8c7e24d334355191a15ff03c2e8d95753956d196ca248ff4461709b"
    end

    on_intel do
      url "https://github.com/Zichao-xu/AXIS/releases/download/v#{version}/axis-darwin-amd64.zip"
      sha256 "8ec2d2630d08d201ef9bd2b178abf358e717e5bbe4413f010ab2865ea76ce2f7"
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
