class Axis < Formula
  desc "Encrypted tunnels and private mesh networking"
  homepage "https://github.com/Zichao-xu/AXIS"
  version "26"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/Zichao-xu/AXIS/releases/download/v#{version}/axis-darwin-arm64.zip"
      sha256 "c12b74c15813f5e7c5831f7af68e7a2c2abee1ea10c2dd2006015d54aaf3021c"
    end

    on_intel do
      url "https://github.com/Zichao-xu/AXIS/releases/download/v#{version}/axis-darwin-amd64.zip"
      sha256 "fcd42e2e0367fb0aace832f76111f7d058b6eca3b7a6b2231eeb268af6212fc6"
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
