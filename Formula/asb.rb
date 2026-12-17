class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.10.0/asb-macos-arm64.tar.gz"
      sha256 "0f06aa69335648e0e2b2237e1f0b3187663407006ee6b17a60272456b94467bf"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.10.0/asb-macos-amd64.tar.gz"
      sha256 "5a6376bce09404a2866cb295dcc704c67bf20c7ac18a76ed850878591a646f00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.10.0/asb-linux-arm64.tar.gz"
      sha256 "028d2ff0113b9dd4674adf11c12429fae3074f78d94b34541ed18600f276b37e"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.10.0/asb-linux-amd64.tar.gz"
      sha256 "7425b75eff95f56d58c568fe730b1d11e499835d90f690810efc60fff627c04c"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
