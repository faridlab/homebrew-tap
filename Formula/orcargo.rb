class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.20.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.20.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "8e8ed9cdc04447281c7aa3022975873f1f06ecfb5ce4fd4bcbf501021cdf75cb"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.20.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "6ebade90d3687b2f3e3818c5acce09792f57f27ed9ef3d7f0d8e7b5815905306"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.20.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17fa27e8090af0002de7a000aa4b4bc349799d1c3c84460adcb744da368f9226"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.20.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8143bb6cbb61e7ab4acda39d69e32fc9da3e5a048c1d45fce075f3eed8998df7"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
