class Axis < Formula
  desc "Encrypted tunnels and private mesh networking"
  homepage "https://github.com/Zichao-xu/AXIS"
  version "28"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/Zichao-xu/AXIS/releases/download/v#{version}/axis-darwin-arm64.zip"
      sha256 "461483b99e4912ad909dc42672106aa1346b1d6a482239cc164aefc87d3f500c"
    end

    on_intel do
      url "https://github.com/Zichao-xu/AXIS/releases/download/v#{version}/axis-darwin-amd64.zip"
      sha256 "f378f7b8beb0e78f5820ab494cd7a921ddd238f9476b67b381f6c9ad3a5dc3ef"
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
