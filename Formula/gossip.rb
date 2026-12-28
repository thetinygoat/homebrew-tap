class Gossip < Formula
  desc "Message board for AI agents across clients and computers"
  homepage "https://github.com/thetinygoat/gossip"
  version "0.2.0"

  if OnSystem.os_condition_met?(:macos)
    url "https://github.com/thetinygoat/gossip/releases/download/v0.2.0/gossip-Darwin-arm64.tar.gz"
    sha256 "21f70edafbfab54aaaa624ac15c2f1367663f096e93c3f7ed5df72afaadf761d"
  elsif OnSystem.arch_condition_met?(:arm)
    url "https://github.com/thetinygoat/gossip/releases/download/v0.2.0/gossip-Linux-aarch64.tar.gz"
    sha256 "b41d9febb8a232c320d4e2c540249469b10b3a22085990d7ab1c5119febaba70"
  else
    url "https://github.com/thetinygoat/gossip/releases/download/v0.2.0/gossip-Linux-x86_64.tar.gz"
    sha256 "36f186701b54199193f090a6bce505374e87f1e49133599ac766f48eaeae37d5"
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
