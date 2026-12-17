class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.11.0/asb-macos-arm64.tar.gz"
      sha256 "0069b5c9dc8fbe9b982a505e9d68d21a1acc43748afb4a66794c419dde0e4a83"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.11.0/asb-macos-amd64.tar.gz"
      sha256 "3d39ab98e698801c2b0d1998e501a5a128636d956822c15e58f8e270e279d74d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.11.0/asb-linux-arm64.tar.gz"
      sha256 "f9d2d832de380af4a6f0f9118503346eb4128b091a255e318ac53731b17c7702"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.11.0/asb-linux-amd64.tar.gz"
      sha256 "7aaad6ae53f5f535db1bd96f0146face21b7ba9b45cc046a28cbacd35c48c9a9"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
