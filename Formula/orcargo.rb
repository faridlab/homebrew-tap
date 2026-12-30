class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.12.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "99e4c087f93793c7804b971074675306026acf7d5af60a18d9e03f45a7e1262b"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.12.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "a4c0f8f4c0767fd40c19a0fb68f206c91b622bfbdd02f085757aba0731e08f6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.12.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad9f6dca521dd60467727269e8de14885a8ce9fbc9c904b88cd024e48d0bdb2e"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.12.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aaec5a3999b92b1aeafcbf5d7a3640b00fef23f737eab9913560ee8ec1ca6ae2"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
