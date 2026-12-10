class Containerhive < Formula
  desc "Swarm it. Build it. Run it"
  homepage "https://github.com/ContainerHive/ContainerHive"
  version "2.1.3"

  depends_on "zstd" => :build

  on_macos do
    on_arm do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.3/darwin-arm64.tar.zst"
      sha256 "aea5134a2c0fe0a33c6b8ca1c9399d55564db00d17cd8905c7e979f8e00f7620"
    end
    on_intel do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.3/darwin-amd64.tar.zst"
      sha256 "aee0bf4d816bc3bf8c24a36a9e30456ae97e8becfb012fe613016abfc54b662a"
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
