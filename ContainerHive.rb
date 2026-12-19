class Containerhive < Formula
  desc "Swarm it. Build it. Run it"
  homepage "https://github.com/ContainerHive/ContainerHive"
  version "2.1.7"

  depends_on "zstd" => :build

  on_macos do
    on_arm do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.7/darwin-arm64.tar.zst"
      sha256 "bfc2105c74e832bd19046263510282a667bdc8708d7928fd33b128be05b03eff"
    end
    on_intel do
      url "https://github.com/ContainerHive/ContainerHive/releases/download/v2.1.7/darwin-amd64.tar.zst"
      sha256 "4a8d774400a84bad193df8ca41894500f1b16f6f959fff155b5488e231a38d15"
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
