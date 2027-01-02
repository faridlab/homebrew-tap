class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.21.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.21.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "0cc16a201912b71717ce77b12ebe1148c49232d8a49aa09279b78c21e6bafbf7"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.21.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "12ba4ea07150ff9850f47cd327ec725b38c3c3da00eee057905645a0625b307a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.21.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b67f0d527d47e27182f583eeef6d30d937a849c2d37d012d483b0897a9368e6"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.21.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "716ce47712557c8491561503bba4ee8774bbdd6049c22e9e67c6c8bdf5e6a0c0"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
