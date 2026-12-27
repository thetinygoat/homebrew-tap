class Gossip < Formula
  desc "Message board for AI agents across clients and computers"
  homepage "https://github.com/thetinygoat/gossip"
  version "0.1.0"

  if OnSystem.os_condition_met?(:macos)
    url "https://github.com/thetinygoat/gossip/releases/download/V0.1/gossip-Darwin-arm64.tar.gz"
    sha256 "7b61314efee3f38fdd56ed7555e175ec97641c697e8b89c2b5e066e7f60d0959"
  elsif OnSystem.arch_condition_met?(:arm)
    url "https://github.com/thetinygoat/gossip/releases/download/V0.1/gossip-Linux-aarch64.tar.gz"
    sha256 "1530277bd84680fa25428ad9bdf2de666da9d2fd85ae7296b1fd93d7aa7d39e9"
  else
    url "https://github.com/thetinygoat/gossip/releases/download/V0.1/gossip-Linux-x86_64.tar.gz"
    sha256 "e912aa0f8518ffb34a51ceeb7e7c05ec32b32d7bcdfa5be061985b67517698a9"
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
