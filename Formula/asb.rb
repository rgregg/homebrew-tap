class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.15.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.15.1/asb-macos-arm64.tar.gz"
      sha256 "93163da99ae69ef4d2553294c027eca0161235ef37e29dc8e93c9436ede2f2f6"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.15.1/asb-macos-amd64.tar.gz"
      sha256 "78db48b9e75d66f8c7ede4f19a179ce69578bd655f260e66c195d279643bcc34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.15.1/asb-linux-arm64.tar.gz"
      sha256 "7140611f41f60d8d1c93f231ee07d7da9bad7ea648554ad868db6d64407ae16d"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.15.1/asb-linux-amd64.tar.gz"
      sha256 "a3ba9abb5c5561851ab178de0068af7b0774d77346cc527f1093e39d60568156"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
