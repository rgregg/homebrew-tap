class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.16.0/asb-macos-arm64.tar.gz"
      sha256 "42a2a205af9c44b4f04552480c63b659fb71729740212d904aa438054845c936"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.16.0/asb-macos-amd64.tar.gz"
      sha256 "d867d1f731ce297d865810750d165aa161c0e3c42747a806434bc6528de686b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.16.0/asb-linux-arm64.tar.gz"
      sha256 "3b3998ea4f7ea0741f07cd9a838d9d64dd5261bac9aa3d1c0d15ec4b19dd50c9"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.16.0/asb-linux-amd64.tar.gz"
      sha256 "5ffc95cbdcced97d43ac7b5c4f2f2843ebc603c0b3015800a09292774cb06720"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
