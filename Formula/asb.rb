class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.12.0/asb-macos-arm64.tar.gz"
      sha256 "d28e12e471736f15ec3531f24a8ab1a2043c47bacea163b06fe0954e13e632ba"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.12.0/asb-macos-amd64.tar.gz"
      sha256 "b4713d9d7c77afb4850aa15534af50c6cdd099221276c8704dfc5fd17d57abae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.12.0/asb-linux-arm64.tar.gz"
      sha256 "c27e4e0ed042f2a3f906ae2b40ad2e4a965a4e7d7f8c8727b9b00e51900237ad"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.12.0/asb-linux-amd64.tar.gz"
      sha256 "6579ff849b009e676a900af44014d0b47f092009eae571a287fb392d2f334fb7"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
