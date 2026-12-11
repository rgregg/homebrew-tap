class Asb < Formula
  desc "Command line for the agent secret broker: use credentials without ever seeing them"
  homepage "https://github.com/rgregg/agent-secret-broker"
  version "0.7.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.5/asb-macos-arm64.tar.gz"
      sha256 "cb13314b9efbcb5bcee32a116c2fc74d28361db8d45dc84a7c780f3cd28e08b9"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.5/asb-macos-amd64.tar.gz"
      sha256 "8effe0497f6c844a728962c71360432da796ee5e8921ffa0301f29fc98d4e012"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.5/asb-linux-arm64.tar.gz"
      sha256 "0976c8f4996840212e797ab661781655b0d21b2d3f16d6986af77891b642ce48"
    end
    on_intel do
      url "https://github.com/rgregg/agent-secret-broker/releases/download/v0.7.5/asb-linux-amd64.tar.gz"
      sha256 "da61101930850e8c349fe111c106609ca80c86c02df736660b1cb5081fac275e"
    end
  end

  def install
    bin.install "asb"
  end

  test do
    assert_match "ask the broker for a secret", shell_output("#{bin}/asb help 2>&1")
  end
end
