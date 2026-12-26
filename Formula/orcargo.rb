class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.6.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "68638f2a0ea01d193aae9d6ff3892c6ee6f6519fb0579746a6b2fa9ed57bbf75"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.6.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "fb2b42fc80759d5e7c5b67b44ca4b48f94d4cefde4e510cd4082319b5d2798f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.6.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c022fc4c450253e18d8e8a34c4f0a6c219bdc9e377b56d8972072dedfdd01ab"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.6.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "efa70b03ac480a437e5e7c66d834b34acbae1d5257cb882a223e10f0fa090f9f"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
