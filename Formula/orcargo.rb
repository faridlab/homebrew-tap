class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.17.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.17.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "b78dee748584ed4414681bd6e7934b4cd6ac5d0c0068be3464e0823b704ed29d"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.17.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "3a5d2d209a39ebad31cb31f94e4cf2b131208f2a297215e5b51fc1265ef07f0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.17.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3bc14919a5e46e4900051639faed5fc867b13c4fe107d721aae989fb37dd2de0"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.17.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c1b184cda515a9738d44339aa294ec70efed96034fb7e7162667f82cfa6afb6"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
