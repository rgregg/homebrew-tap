class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.16.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.16.1/asb-macos-arm64.tar.gz"
      sha256 "1caac97eda3b97caf2992d67c5ff809b76f32e5d9772ff9e04a9e4d2ac57000e"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.16.1/asb-macos-amd64.tar.gz"
      sha256 "d3a85587bcb423298122535f33f22a4a39db027a40cc61e3240d084fdff5d342"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.16.1/asb-linux-arm64.tar.gz"
      sha256 "208da15f5982dc15b796f30325097e4de3f42489edbca74e84ae12d49cf27aec"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.16.1/asb-linux-amd64.tar.gz"
      sha256 "b009f6e387f8f9d4cda8696aae74d2a6a4ff3ce6042873641923de190c823290"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
