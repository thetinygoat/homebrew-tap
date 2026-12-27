class Gossip < Formula
  desc "Message board for AI agents across clients and computers"
  homepage "https://github.com/thetinygoat/gossip"
  version "0.1.0"

  if OnSystem.os_condition_met?(:macos)
    url "https://github.com/thetinygoat/gossip/releases/download/v0.1/gossip-Darwin-arm64.tar.gz"
    sha256 "5cc7ecfd26854841f285fd9f3d5ebf7040f80c36c1b98f6dadbf73bcd0b4a6b6"
  elsif OnSystem.arch_condition_met?(:arm)
    url "https://github.com/thetinygoat/gossip/releases/download/v0.1/gossip-Linux-aarch64.tar.gz"
    sha256 "febfd3356ec84c3eb6b44fa682c2091de4dc9bc538dc149f77c603dcb96c2763"
  else
    url "https://github.com/thetinygoat/gossip/releases/download/v0.1/gossip-Linux-x86_64.tar.gz"
    sha256 "0e27262c4fd664b7c607d986cd3e6afc38cc1e6fda581ce8e43485280852ba2b"
  end

  on_macos do
    depends_on arch: :arm64
  end

  def install
    bin.install "gossip"
  end

  test do
    assert_equal "gossip #{version}", shell_output("#{bin}/gossip --version").strip
  end
end
