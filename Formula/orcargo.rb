class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.18.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.18.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "4519cf98338c1f6a76b32f27b40069045fb44c123108497b610998a5e893f426"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.18.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "01b06c090e7dcf8a2adc43d0527b2b55fe5132cd188620a1b7e9db4f7ea95d70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.18.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4e82dad59d750e9103f29a5fe8f28cf898ecdda647f1103f7be91e495c901bb6"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.18.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c93457e9c6c54924b967a6bd21324e9c5196789207db16d4d3ebb5ca48a2396"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
