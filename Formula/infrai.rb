class Infrai < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/infrai"
  version "0.123.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/infrai/releases/download/v0.123.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "4cd0326d81812ee0deecd377392f8a4b23319e641443ee4d145cc696655628bd"
    sha256 cellar: :any_skip_relocation, ventura:       "2b7659b1ce9d44e4006fb5e724d689a2e586e1447d338feaa0e38a1dd7b5205d"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "6ead900f6064878947b0edb231e87490e7f8755819200a01510de2b85715d944"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4c5c84f4811fbd6fa3d9fc33e29ee1441f467ae05b3089ec051cdc4cd3036b54"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/infrai/releases/download/v0.123.0/infrai_0.123.0_darwin_arm64.tar.gz"
      sha256 "df7eee9f2a745ee6cb40a112b47d378443d14a19c3e4412993d9779c5d0ea4eb"
    end
    on_intel do
      url "https://github.com/agardenat/infrai/releases/download/v0.123.0/infrai_0.123.0_darwin_amd64.tar.gz"
      sha256 "dbb0e0b131797a4398e43b2e8e31611e1fd65a79ee8a9d9d495e804c9229e768"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/infrai/releases/download/v0.123.0/infrai_0.123.0_linux_arm64.tar.gz"
      sha256 "cbfaef0ce6c544a800813af976335093c57e4f94f0ad1096aa362ef77bdc0770"
    end
    on_intel do
      url "https://github.com/agardenat/infrai/releases/download/v0.123.0/infrai_0.123.0_linux_amd64.tar.gz"
      sha256 "437d4172cfc167c3f014d3009b2d50af83605ef63e142d492c5e5ef78b59db14"
    end
  end

  def install
    bin.install "infrai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/infrai version")
  end
end
