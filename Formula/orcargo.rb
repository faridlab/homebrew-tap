class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.9.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "8f62f8f93082c87184530b10b5fb66c5bc201e127f72f8859e67949901fce5ed"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.9.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "fbd5b31328db20689c2883daa24c82d70aba6ab964870e4ddba66d0bb88ef669"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.9.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dee95a156f192846ee65ea8339af9a85a5cba99bfdc9be858b9bef6f0be16ce7"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.9.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "82aaedca30b8e734a585ffb8cd2ebe8048d02b2e45294bf8705de95f99a3eb9d"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
