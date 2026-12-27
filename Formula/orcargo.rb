class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.7.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "635c1d50a62e33f552f03ea403342edf59de6389e03f01a6a110fab3b1d6daa3"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.7.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "8011958596276ca0bc5090cae34bd555c8f9b6180b8ac7c8bee9257ddc49a0e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.7.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "312b623ed52b6a13003cd01c24f2cd9934fd85f59a59c2cb9bcd6d209d72275f"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.7.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0933669d5a55253990b5ac3a13f15c98546b1fb1a226635382d3fcc14b8beb4b"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
