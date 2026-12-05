class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.0/asb-macos-arm64.tar.gz"
      sha256 "b531835c7544067d3a2502527a17a10213f6a48f9bf2772829b1a8f1db8fee5c"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.0/asb-macos-amd64.tar.gz"
      sha256 "2a7cf8bc6b878ac897dc35d50ae96c3ee04fc648afb722729f70b77d373a181f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.0/asb-linux-arm64.tar.gz"
      sha256 "3b57fe973a67d4c53a9ee32b07fb6825fd2f3b5cc5d2e4c33d1287b2079ff43f"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.0/asb-linux-amd64.tar.gz"
      sha256 "d45b3838b781f4256838bf89dd42af1d6d4e8a123507bdb005f5b8d2dd976f05"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
