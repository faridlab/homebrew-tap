class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.15.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.15.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "f2335468457907a93b5fa3329d52e4f4088b9fb5fd9d116f32b2e4e9fcd9dc6b"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.15.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "eed3694bd7bc289d750707b120b43b9198a082a046443b09f11914381cf88e6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.15.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ce4c93ab540ef5b04674beb3d37f689dd6d29b10ec2a2d0794d0824180984901"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.15.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5385ee3168ad4c7a5437fc3cc3a958f68d3e4b07069e81df171a6a96c49b1c54"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
