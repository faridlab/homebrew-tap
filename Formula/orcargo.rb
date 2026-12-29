class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.8.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "15df56f971935cb94fdcdf6f4b0596c80a9f7aac2eaa43b060bd1dd7e1615d28"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.8.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "aaf435748ab7ca14dd251b99e068a9117ea111fa198057d976b0c15f22a31cf3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.8.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d5ceccf972451b723a9077faac0968cf9dfcbd7be5c4ddf0f631ba5eb9b8b61"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.8.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa2917573b840c15b5a4f8909824bc9a3f7fb1757b3aebe34407ac499f603607"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
