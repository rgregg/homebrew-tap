class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.13.0/asb-macos-arm64.tar.gz"
      sha256 "501991373d8cadf5cc5d93e69210c1ac5b52967301da3ee1bbdacc41cd49d25c"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.13.0/asb-macos-amd64.tar.gz"
      sha256 "25e18b74db51a906484f632d82f06a97de5425354738fa608ae04b682278b66c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.13.0/asb-linux-arm64.tar.gz"
      sha256 "3cc6ad55b36ce74be952ab2dfb0d3313e6a0a7d85e03caa56162514e7767951d"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.13.0/asb-linux-amd64.tar.gz"
      sha256 "d70b7841222a50f0027ae7d3c7bc470386253c59ce114066268e9487c46bd58e"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
