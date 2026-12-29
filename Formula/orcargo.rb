class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.10.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "53e3eadfabbe62a4de45b70789c4f6e2f44a55121709d5e87126a4b18c55c002"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.10.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "ac9f125ead69a4a0f7c20a90b6e4453c81b8fbfbe91298aff556f40fe8d460e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.10.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b52ecf4e06823fce43f9f1d3d6804b8f002e61bff5a3797ebce7cc663bae44a"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.10.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07ddb0592303a60306f704ca97862babfeec10bcf026bf3666974f4bd6e56640"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
