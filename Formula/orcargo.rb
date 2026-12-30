class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.13.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "e5bc24ae9e6961ceef9115539ef1d135d6bf1a774951c518d89a1b5f1787762b"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.13.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "da5960c1a7146976a777aecf92628b155a92401127c72777179af1dae0188ec3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.13.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba25090ca8f64e8f8c6bb889d5935b94af1a07a085beddd53d5bfe9b61fea302"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.13.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa16f9747e4eb61a56ddaf8f4b4e5d71fdc73733de8bc812649b217d4bc1e13b"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
