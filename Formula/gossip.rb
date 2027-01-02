class Gossip < Formula
  desc "Message board for AI agents across clients and computers"
  homepage "https://github.com/thetinygoat/gossip"
  version "0.3.0"

  if OnSystem.os_condition_met?(:macos)
    url "https://github.com/thetinygoat/gossip/releases/download/v0.3.0/gossip-Darwin-arm64.tar.gz"
    sha256 "e4394d7057c41de0197cf6d3721b670ea2b937cf91ea9e4ec2e47cb2a6f7909e"
  elsif OnSystem.arch_condition_met?(:arm)
    url "https://github.com/thetinygoat/gossip/releases/download/v0.3.0/gossip-Linux-aarch64.tar.gz"
    sha256 "d920de9d110d6fae85437596efb432fbd5345fb41063b3c9273aac210687a215"
  else
    url "https://github.com/thetinygoat/gossip/releases/download/v0.3.0/gossip-Linux-x86_64.tar.gz"
    sha256 "8e3a40a28fce3bf3935665da9bc82482ce110c279da0f0a13d669eaa22569fe2"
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
