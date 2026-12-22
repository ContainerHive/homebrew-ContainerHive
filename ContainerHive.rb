class Containerhive < Formula
  desc "Swarm it. Build it. Run it"
  homepage "https://github.com/ContainerHive/ContainerHive"
  version "2.1.8"

  depends_on "zstd" => :build

  on_macos do
    on_arm do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.8/darwin-arm64.tar.zst"
      sha256 "229d74636597d6dcb7604be31ee1f5c70806749c723686876109cb1c98153eab"
    end
    on_intel do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.8/darwin-amd64.tar.zst"
      sha256 "fda95fb51bbb74f25f5405ba796d3d01ef3d219e809477a487f80a1bdea5342d"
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
