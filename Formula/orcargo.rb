class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.16.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.16.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "a663ac32ea2a0cf414ecd23c50a660b5f4ff2803f58b0817acc25d70db9015af"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.16.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "c75a5d162ad1ef462f3f35d056c8037a7fad71c26575a53ef8fa23c23e5c6dc4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.16.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "343d6d6c626d4b64e33150cf633888e367511b43b3fcdb62fce73046f5500e27"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.16.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f3a85519d7b471d16effba3a5f9f552e483dc13158cf876a3a9cff60a3cda92"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
