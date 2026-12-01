class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.6.0/asb-macos-arm64.tar.gz"
      sha256 "409f9fd92b2399879f1a7d711409c5383a36dc9c9964ad0b299dcd87234a5afd"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.6.0/asb-macos-amd64.tar.gz"
      sha256 "f9f4aac3eec0adcfc4cb0d4e07270b2f44e8f98b5bce8f28d6a0987a9f69a0db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.6.0/asb-linux-arm64.tar.gz"
      sha256 "0f0e6b74d522b9d1ba3e897f390657a5a499fa573ccef191405747daa013c645"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.6.0/asb-linux-amd64.tar.gz"
      sha256 "a6352399d05b2a3a38b8ba06138fdea09309d1e03684d93dcf8ada4d833e4fbc"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
