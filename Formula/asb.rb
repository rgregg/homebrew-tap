class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.9.0/asb-macos-arm64.tar.gz"
      sha256 "b03d24fa321079c1d05e823288200b32da2b0b1f6ebcbd32f6c45cca55c2f9c4"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.9.0/asb-macos-amd64.tar.gz"
      sha256 "64f12a48510063d9f307857306c60a0323a962c26c42f9b4a9ddded37f581524"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.9.0/asb-linux-arm64.tar.gz"
      sha256 "7a97698eb9c84dad4630c6fd35086d9689c1e8097e9e40d108eaeaf707b83c11"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.9.0/asb-linux-amd64.tar.gz"
      sha256 "dd91c4e800d400d3fd08b8e28c83d990f0522b4c46cebff8f01f270e972ad586"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
