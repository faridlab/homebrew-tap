class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.19.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.19.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "b50376c6024a2c89d609256acfc3ae34b603f14284008325f7a4862cb828041b"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.19.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "170bfe3549bdf4b539086a16cfe86454ace669ad1d351412e4ba2a9d8c3a6251"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.19.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "40b581253fc6d65cfceb75ff0f9b2549bea41413a286717c3372bb5b3b35b35d"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.19.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "117d7f41339a11ba2c3ab32089a006a1e7b6f517c144517ee28e3d307201428c"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
