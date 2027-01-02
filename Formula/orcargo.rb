class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.22.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.22.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "e5cf40d80e9e6f72021d78673095b39df0c44a01200b9a5cdfc0d8730f298613"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.22.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "25335a1c66b004ef72de9c2233f8f64edea95e318232ab185d9a7c833d50d9ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.22.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7535ca7f8756f6b850640682ae4fcb389d6804f33ea86689ef1bfe4572ff7546"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.22.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "851cee67e6e20b735ad81d6ae3b3dcafda05172ee2f9e60fec314304e23e42e0"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
