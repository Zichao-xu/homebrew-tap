class Axis < Formula
  desc "Encrypted tunnels and private mesh networking"
  homepage "https://github.com/Zichao-xu/AXIS"
  version "23"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/Zichao-xu/AXIS/releases/download/v#{version}/axis-darwin-arm64.zip"
      sha256 "0b590cd2fc7d2a01b7ee3f0fbc4d7e8c78d1bd4d9b11a8ca365e78dbf0153632"
    end

    on_intel do
      url "https://github.com/Zichao-xu/AXIS/releases/download/v#{version}/axis-darwin-amd64.zip"
      sha256 "97c29a81544f9f074978c9c9481b5563486ae2620fb95329cb07edaadc01240b"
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
