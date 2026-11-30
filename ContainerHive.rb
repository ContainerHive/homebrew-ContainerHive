class Containerhive < Formula
  desc "Swarm it. Build it. Run it"
  homepage "https://github.com/ContainerHive/ContainerHive"
  version "2.1.0"

  depends_on "zstd" => :build

  on_macos do
    on_arm do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.0/darwin-arm64.tar.zst"
      sha256 "43e1bccdc5c34ca1f4a94ca4bb55afad6316a51d4c447056a189127e36827f41"
    end
    on_intel do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.0/darwin-amd64.tar.zst"
      sha256 "1fc0ecf0344577541c63c516afe616a83426fe36f609665b6f00e2c0e1a34c82"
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
