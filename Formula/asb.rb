class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.1/asb-macos-arm64.tar.gz"
      sha256 "4ad9f4a052bb9db7dfdb47e87e52a5e7f1f44f89720b99a1a038e4a1c83c5b03"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.1/asb-macos-amd64.tar.gz"
      sha256 "0c3ca85b29eb5787ae12a90eed25ce9b0029778937de9c80e32445468474a4cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.1/asb-linux-arm64.tar.gz"
      sha256 "c76554a8e3fa2826837d39e86f5b8eea1a7db3cf0eb0a31b929216e2f8a36dc7"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.1/asb-linux-amd64.tar.gz"
      sha256 "0b4d2e863de4fbd8c6b1b706ef44a6f4fc5d30d631ded5a62909d0932a8a3b83"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
