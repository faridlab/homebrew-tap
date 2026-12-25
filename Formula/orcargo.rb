class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.4.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "e5acd122d81dabed23fd0d22bd58b4830f16760385a5b0804131081a089b046a"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.4.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "220464ab3f3a3a2002f77e2312c258ec160e486e6b55ce95783f806faccd275e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.4.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28322f7833be0513e7407d6597e6d6feaaefbd876ab751ba0f96de106ad2ef75"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.4.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "11e2a752a40d6f7e325590e51710f26b5fbbb8e649ea972decddf5d0ca3a9cb2"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
