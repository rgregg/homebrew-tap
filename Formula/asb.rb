class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.8.0/asb-macos-arm64.tar.gz"
      sha256 "2ffe10acb5532dc2ff9ca6bbfb5e6db5086ce1cee39dcae7f2576e97ecf609ef"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.8.0/asb-macos-amd64.tar.gz"
      sha256 "5d85e6985d4581edd13dbef192938757479a41bfa7e1295d57e7439e8c87214d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.8.0/asb-linux-arm64.tar.gz"
      sha256 "4cbf7531e9a93e1a9bce4469326773c9bc8f74df061be2ae8299a9fe8c336df7"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.8.0/asb-linux-amd64.tar.gz"
      sha256 "f6c2b94e4a75d7646996b215e066b9b7bbb347904518d87844f9a40e12f0a0f3"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
