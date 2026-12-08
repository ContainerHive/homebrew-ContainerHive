class Containerhive < Formula
  desc "Swarm it. Build it. Run it"
  homepage "https://github.com/ContainerHive/ContainerHive"
  version "2.1.2"

  depends_on "zstd" => :build

  on_macos do
    on_arm do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.2/darwin-arm64.tar.zst"
      sha256 "63fec1434c95f00dbae1f0b727b21642fee355bbfbbb5e508bccbf9286960ffc"
    end
    on_intel do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.2/darwin-amd64.tar.zst"
      sha256 "143e03b1e4543cd0a0f4a661b133f41ef0556331401770fb53e630385d0fb67f"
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
