class Infrai < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/infrai"
  version "0.119.1"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/infrai/releases/download/v0.119.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "6e5ed1a1728e8998182fea2ce56a0252e0b3e7938fe410c7380295fb0236eb66"
    sha256 cellar: :any_skip_relocation, ventura:       "5332d536f8c9fae8e14ab02d52eee5e9050e9db95d5a26b59539f391a642d634"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "cacbee7fd103f0a17053f0678eb3ee8828d84ad9dac9397b4e520abd2f796e2d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e6429f204a7858c252256a4a21e81996b8fd2fb4d7457e8ecd6036992678b35e"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/infrai/releases/download/v0.119.1/infrai_0.119.1_darwin_arm64.tar.gz"
      sha256 "da3ccdb104332147d1a9acb19fb5064435a39b927aaa7cfe3538efe2905a0818"
    end
    on_intel do
      url "https://github.com/agardenat/infrai/releases/download/v0.119.1/infrai_0.119.1_darwin_amd64.tar.gz"
      sha256 "7835c3165478453143dc1accce1d0d53f072561d8ec6d2d2e390ec8237256464"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/infrai/releases/download/v0.119.1/infrai_0.119.1_linux_arm64.tar.gz"
      sha256 "46ae1d1e35d1a81ed7afd5d09042033f09dcdb8ff05f74386ef5bb7fe186ab50"
    end
    on_intel do
      url "https://github.com/agardenat/infrai/releases/download/v0.119.1/infrai_0.119.1_linux_amd64.tar.gz"
      sha256 "8b90f35346cf684d58b9dff27b29729891e57a15b8948f67733e88edad9af993"
    end
  end

  def install
    bin.install "infrai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/infrai version")
  end
end
