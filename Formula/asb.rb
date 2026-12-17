class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.8.2/asb-macos-arm64.tar.gz"
      sha256 "2f238fc3551ea766c1ad81df2a40c0446da40c0a07d84f35cfe3687de67e7230"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.8.2/asb-macos-amd64.tar.gz"
      sha256 "2f4c8bd61dbf7f598a91d6193452e0a762d58ec5ba5eed094d72f117973f0700"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.8.2/asb-linux-arm64.tar.gz"
      sha256 "d162ee1c67cbb149a8a457956c42c0e9dad4932e141d8be5d9c9e290f3e62c62"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.8.2/asb-linux-amd64.tar.gz"
      sha256 "3baaee11de0593438618e094615e8fe845f7e39830e85d15d98cfd7c38c71b87"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
