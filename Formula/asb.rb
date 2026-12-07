class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.2/asb-macos-arm64.tar.gz"
      sha256 "d113a4ec85df758765d6b77a1dd35eacab7ae91ea04e519855f67ccaa1a7bdfa"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.2/asb-macos-amd64.tar.gz"
      sha256 "85ac0ea0c8f45d74b29544635bf31774be496af92839fba6638075ed5e6092c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.2/asb-linux-arm64.tar.gz"
      sha256 "86cb7a70550b67faefce7f15f567247232670afa9f7818e06983bc45f67bd3ca"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.2/asb-linux-amd64.tar.gz"
      sha256 "a68d27d2098ae6037e55c324c2e3f899236d66c9535bad86e0366aa0ad9b9693"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
