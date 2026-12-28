class Infrai < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/infrai"
  version "0.121.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/infrai/releases/download/v0.121.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "9c3492a8c8d02a87ced23634555f3adfe76561d11dfd4410ec501c0d8e0b1497"
    sha256 cellar: :any_skip_relocation, ventura:       "aac4d5341a26a6b63cc8716d174ece1e05fd1cec414d0a4948bda90a8331410d"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "924b41b48d8333783c2983d8d17ecc314feb68df9f6087a030281b13e0c068f9"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3c15796c7c224ba66d6c9d3e056a3ec542d9db27266c7b5557e85122bfd8890c"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/infrai/releases/download/v0.121.0/infrai_0.121.0_darwin_arm64.tar.gz"
      sha256 "9cec6968937875c673f3fb54de79644cf51c147ae3c1e532a1c44c68091e2109"
    end
    on_intel do
      url "https://github.com/agardenat/infrai/releases/download/v0.121.0/infrai_0.121.0_darwin_amd64.tar.gz"
      sha256 "7ed4d79b3c6c0c0f54ac21e8af304496cf4d1e4e334a095b64f8af7ab626f00a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/infrai/releases/download/v0.121.0/infrai_0.121.0_linux_arm64.tar.gz"
      sha256 "dbf7de1f1a7bb9325aaf4d120b02d0cd364ef2ba8d608fa945c581aa409444c1"
    end
    on_intel do
      url "https://github.com/agardenat/infrai/releases/download/v0.121.0/infrai_0.121.0_linux_amd64.tar.gz"
      sha256 "f25a8d27cd8c7d7ce073645c99583aa42a850680c286fb461fcc00ada2284453"
    end
  end

  def install
    bin.install "infrai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/infrai version")
  end
end
