class Containerhive < Formula
  desc "Swarm it. Build it. Run it"
  homepage "https://github.com/ContainerHive/ContainerHive"
  version "2.1.5"

  depends_on "zstd" => :build

  on_macos do
    on_arm do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.5/darwin-arm64.tar.zst"
      sha256 "a6cdefa50e395d14409ba8bebbb53f3d2134a2f507cf8c1c59469b51372a055f"
    end
    on_intel do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.5/darwin-amd64.tar.zst"
      sha256 "8506d35b2d4f24b780266e8a74cbe2641ece1b2dcadcfc7a903e0ffabf747a98"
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
