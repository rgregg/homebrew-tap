class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.14.0/asb-macos-arm64.tar.gz"
      sha256 "423fb2a7c27a1452095ec1ab7add1cae1efcf4215aacbf47d19eb433b4f47193"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.14.0/asb-macos-amd64.tar.gz"
      sha256 "3d9bf5b8e0801503d0dc4d36a9f11fc713017da29297ce87d9b262260ecbae43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.14.0/asb-linux-arm64.tar.gz"
      sha256 "b1434011d2f655ef00063093335aadc660209966832296bc80342707651d8b74"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.14.0/asb-linux-amd64.tar.gz"
      sha256 "156316b27bde199cc75a3130f6505dfa2d2e55c1b807980698199e01d1d3a15a"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
