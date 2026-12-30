class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.14.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "cc95a881a705da41583a31b89d30ff676c6b6f84476d97052ab9f6e4c5bf9dda"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.14.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "7eb0baa89bbcc6dd7c142fe2673cf7d142358486a87d7248702ecc7ff8da8372"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.14.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46df8d59b4f6974d5547bac898c6df910ff4c28d4e95ed71b2998b376a07a421"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.14.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f429cc7a52eb1ad3e2b6a6350a408caf687b10dbc086a32e55f05b9b577b4e80"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
