class Containerhive < Formula
  desc "Swarm it. Build it. Run it"
  homepage "https://github.com/ContainerHive/ContainerHive"
  version "2.1.1"

  depends_on "zstd" => :build

  on_macos do
    on_arm do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.1/darwin-arm64.tar.zst"
      sha256 "c0284d67274a8c00a2960234e12cc8a71697e62175e1b6c5821bbec2bcd58fff"
    end
    on_intel do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.1/darwin-amd64.tar.zst"
      sha256 "0d4c7fece47ee00bb40e3bbc0e8295e0b0fcb51f7e65221cfeebc96e35fd497e"
    end
  end

  def install
    bin.install "ch"
    prefix.install "LICENSE.txt", "NOTICE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ch --version")
  end
end
