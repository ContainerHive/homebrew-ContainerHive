class Containerhive < Formula
  desc "Swarm it. Build it. Run it"
  homepage "https://github.com/ContainerHive/ContainerHive"
  version "2.1.6"

  depends_on "zstd" => :build

  on_macos do
    on_arm do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.6/darwin-arm64.tar.zst"
      sha256 "5ec38b79d1017701cb9066f8680150fd9489a54b54616b164817cf3d32f8bc2e"
    end
    on_intel do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.6/darwin-amd64.tar.zst"
      sha256 "11c269218cea8cc352b26573d91a77e8e2b3b4b18698e1d16a9068f07e8bf67a"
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
