class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.12.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.12.2/asb-macos-arm64.tar.gz"
      sha256 "8a460f1e9b2ac6fe9429bf88926677aa3c46a45d78bdd45912a6a89310afac80"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.12.2/asb-macos-amd64.tar.gz"
      sha256 "a1526c4b858ad5cb8eab0c81ec82382b0a1554119b65e69ef171fad06e843678"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.12.2/asb-linux-arm64.tar.gz"
      sha256 "e9563e476d729b79e892dcd6054546933b05a6324491b4db75df72021bf2c198"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.12.2/asb-linux-amd64.tar.gz"
      sha256 "8e93af9cfb72470706a486c6d15b04fcdfab2f21e01920c318631fb944182dbc"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
