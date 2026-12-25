class Containerhive < Formula
  desc "Swarm it. Build it. Run it"
  homepage "https://github.com/ContainerHive/ContainerHive"
  version "2.1.9"

  depends_on "zstd" => :build

  on_macos do
    on_arm do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.9/darwin-arm64.tar.zst"
      sha256 "4651c07560bb0c01ae6c3cc86a21730e4c678208bbb750a249afb4dd8ec7a029"
    end
    on_intel do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.9/darwin-amd64.tar.zst"
      sha256 "d087607006eb9b4ea310a8b76675f18de52058e1a5a7ee8fc2595e53735139b2"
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
