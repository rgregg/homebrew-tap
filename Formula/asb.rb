class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.6.2/asb-macos-arm64.tar.gz"
      sha256 "fae4358c3851fe8fefca8c9debcdec54371ac0dcdedb09f7c653d9cb43efe224"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.6.2/asb-macos-amd64.tar.gz"
      sha256 "44002681d1c9b93e81466c90e5b4bf74c0b58f21f3b53d1324fa26b28ecd7c92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.6.2/asb-linux-arm64.tar.gz"
      sha256 "57048957163405418dc8d95ba9c2b586a594f6ceb95870cddaf3642febdb8cb7"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.6.2/asb-linux-amd64.tar.gz"
      sha256 "a0bf89b16b6d84a4bc22968b83d002661071a329466cb7dee4e6ff073f657832"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
