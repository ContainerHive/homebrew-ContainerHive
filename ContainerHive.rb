class Containerhive < Formula
  desc "Swarm it. Build it. Run it"
  homepage "https://github.com/ContainerHive/ContainerHive"
  version "2.1.4"

  depends_on "zstd" => :build

  on_macos do
    on_arm do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.4/darwin-arm64.tar.zst"
      sha256 "43d2f4935485adec06ed022f5217be6f8c32554f38f8c9128198353ba0b2c986"
    end
    on_intel do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.4/darwin-amd64.tar.zst"
      sha256 "9c12a4e2e624a05674c3939713dfaeaf751441737b2f37b01e42756a356c6c44"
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
