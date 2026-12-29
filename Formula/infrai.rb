class Infrai < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/infrai"
  version "0.122.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/infrai/releases/download/v0.122.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "6921b7dcacf26f8527c71b45a2ce9c91f51662e1ccf40592d0699f4be87fce39"
    sha256 cellar: :any_skip_relocation, ventura:       "34ed20285a8a0f4fbe4e2b7fe5d2757b6ad79139d299daaaaaf03b606da4b5b3"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "cd674e187df127540faca6cc2abb6b4e67c0c32aa9eb64dd519d3b0996a0faa1"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5e68d6315412288716bd1a0b4660b76af5aedc1ddf0deaf8adba4f3673a9cf2b"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/infrai/releases/download/v0.122.0/infrai_0.122.0_darwin_arm64.tar.gz"
      sha256 "605d4fdb9d4219fc63027af84670daecba6d27a232f87868e01ba3a0ae969b9d"
    end
    on_intel do
      url "https://github.com/agardenat/infrai/releases/download/v0.122.0/infrai_0.122.0_darwin_amd64.tar.gz"
      sha256 "b6d4515f6edc6c84f9688d7f4544a6a3384dadca81e98315b2e9992748b192d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/infrai/releases/download/v0.122.0/infrai_0.122.0_linux_arm64.tar.gz"
      sha256 "235eb685244bf6997525e49d4bcc49c029d9197c0409f55ce813333eeb674ff5"
    end
    on_intel do
      url "https://github.com/agardenat/infrai/releases/download/v0.122.0/infrai_0.122.0_linux_amd64.tar.gz"
      sha256 "f3ab8903b91ef760025be9914d16e018474f371ce472864b5827bdac6894ecc7"
    end
  end

  def install
    bin.install "infrai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/infrai version")
  end
end
