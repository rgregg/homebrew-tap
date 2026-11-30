class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.6.1/asb-macos-arm64.tar.gz"
      sha256 "2783f7b2683ded2ab396c66db8048ad499337f75dbf88a4bb6afb36944f94ad1"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.6.1/asb-macos-amd64.tar.gz"
      sha256 "2536ed6b60104d09dffc1d896bb52e11b6dcaf9ce6ecbba08262da430296ae09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.6.1/asb-linux-arm64.tar.gz"
      sha256 "ad98271a63e7187a87dcfd8cfb65ad21d7994a84257e874f3c2c3b084b7caf87"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.6.1/asb-linux-amd64.tar.gz"
      sha256 "7eede09dc16402f77a75e76ae1bd58d66ffeea237aa40ae1fa93d0d5efef0afb"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
