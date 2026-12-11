class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.7.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.4/asb-macos-arm64.tar.gz"
      sha256 "33f7f95c79ef18b70722e0a385dd27ecfb075accf51d61ff82e8bd65e5e1362c"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.4/asb-macos-amd64.tar.gz"
      sha256 "0a40df629b139b0f3dbc7690b084d966fbb0561e3d99cd9e8bc6524a9a676d45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.4/asb-linux-arm64.tar.gz"
      sha256 "8f7f1fa8d7304887ea052ad767c82a8c6ce5da9718a434a87517f9a9258bb2d3"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.4/asb-linux-amd64.tar.gz"
      sha256 "e1ee4e9bd1f926b76922c53516539378a6ec94bf3041420994c9296ff67fc5b9"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
