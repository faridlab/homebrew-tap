class Orcargo < Formula
  desc "Checks, runs and safely updates Docker Compose stacks"
  homepage "https://github.com/faridlab/orcargo"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.11.0/orcargo-aarch64-apple-darwin.tar.gz"
      sha256 "c2ea1f0abe60e6c5e7b6d1dbff0351a882aca67353beef15760668b53e1a7866"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.11.0/orcargo-x86_64-apple-darwin.tar.gz"
      sha256 "0ae8985f0c87ef5d2813b71e7561a4d2b1532d240b7b30895dd7fa6b23a3c0e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/faridlab/orcargo/releases/download/v0.11.0/orcargo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "681a56041cd97d9fe4062ab52ff9b7c70ba48af1f208352003fb44b0555d4fcc"
    end
    on_intel do
      url "https://github.com/faridlab/orcargo/releases/download/v0.11.0/orcargo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e66dbf8eb2e9164f5dbac4db326e2d941cb03333838951a93b4bbf9073c833c2"
    end
  end

  def install
    bin.install "orcargo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcargo --version")
  end
end
