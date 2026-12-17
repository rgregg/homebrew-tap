class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.8.1/asb-macos-arm64.tar.gz"
      sha256 "151467087247741dedd54414d32407556b87a809ef2a0b139574d0cf975a3bdb"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.8.1/asb-macos-amd64.tar.gz"
      sha256 "c8aacead72925f17716a96e81e70dbff0137d160b88b02172295583fe6928007"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.8.1/asb-linux-arm64.tar.gz"
      sha256 "35c78d47c765c1eff7c08040d02080dccd0d47916c5e7fa63e333a39eb6d0718"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.8.1/asb-linux-amd64.tar.gz"
      sha256 "18c8613caa95a01e16826e7c1ebec40bf7ff3ec4fd41c4c29c28c91e5b0fadf8"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
