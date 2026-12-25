class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.5.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "e895c1295ca20c33d631c71c0801a6f51dedccf38440b1ec77182b90bfb11fba"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.5.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "00caf48dffde0ae6ac6755baede960cc435b2cb33869724fe1f10105630ba225"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.5.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7683deecd3cdba53457ecb7e1499126349c55250443a1ad7bc58618cdc8cbef9"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.5.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "792bff3607726c5d32b4e784edd951dd42c3a8e376b991f5176aaea0927d8274"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
