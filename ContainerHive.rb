class Containerhive < Formula
  desc "Swarm it. Build it. Run it"
  homepage "https://github.com/ContainerHive/ContainerHive"
  version "2.0.2"

  depends_on "zstd" => :build

  on_macos do
    on_arm do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.0.2/darwin-arm64.tar.zst"
      sha256 "df8953dd4c6af299733847c604f0f3426dbf4229f0a2a6e385d980ebb8345db7"
    end
    on_intel do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.0.2/darwin-amd64.tar.zst"
      sha256 "fe3360cce4d30beb38636117d837650e6d001d4f4a670f872f8adcb5df44229e"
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
