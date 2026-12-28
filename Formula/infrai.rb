class Infrai < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/infrai"
  version "0.120.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/infrai/releases/download/v0.120.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "d330dcc4c1a76d45df3d8ac070ee9866ef32a4ad181c77bc356adc015164122f"
    sha256 cellar: :any_skip_relocation, ventura:       "7d0131783d004489cfaa4f1c9134027045d185398cfa3d6984c4ea074751d2b9"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "07c9a63a7d3d95f58ca3285294854dad2a3395268d960db540c414c367565624"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "46b71b3dc35734e31a62542128c38f38ba92fa2fcff96bf671027de18ebe0634"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/infrai/releases/download/v0.120.0/infrai_0.120.0_darwin_arm64.tar.gz"
      sha256 "3de0af6268bd9eb9de6f7c8969b9a7fd96d5a050ba68f83d4a82e5827c5de655"
    end
    on_intel do
      url "https://github.com/agardenat/infrai/releases/download/v0.120.0/infrai_0.120.0_darwin_amd64.tar.gz"
      sha256 "607d47714771a82805a12542e528f6603b3c647a16814c128260ee8911bffed8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/infrai/releases/download/v0.120.0/infrai_0.120.0_linux_arm64.tar.gz"
      sha256 "cc974b029c115cd8dbbfb5d1e682916c93839bb600514c1478e3d07867277199"
    end
    on_intel do
      url "https://github.com/agardenat/infrai/releases/download/v0.120.0/infrai_0.120.0_linux_amd64.tar.gz"
      sha256 "1a377bc020a5c2d7472785444b48303fb1e56d0f48febe083c4864e57665ce4b"
    end
  end

  def install
    bin.install "infrai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/infrai version")
  end
end
