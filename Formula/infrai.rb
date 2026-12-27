class Infrai < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/infrai"
  version "0.119.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/infrai/releases/download/v0.119.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "ecc2212dac755fbf2071eafa3b14f92b60502b0bae80cc1c434c23dd578e3d6e"
    sha256 cellar: :any_skip_relocation, ventura:       "d03cc8792b6431bd13c69a8d3f56c53e34087240cee42d451228bd4d33190c8f"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "262f70d945e7e5717b6c6a9ff8c942361b09e08e438f4f3a1e2e90bf02a85786"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2cfc2ebcf696f9e4fff902e824d4478098b5625532b833488db7680e496f0aeb"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/infrai/releases/download/v0.119.0/infrai_0.119.0_darwin_arm64.tar.gz"
      sha256 "45c9a342ad19d1402bfea395906c18e6b7ee676795464608e5bd63ee21dc9095"
    end
    on_intel do
      url "https://github.com/agardenat/infrai/releases/download/v0.119.0/infrai_0.119.0_darwin_amd64.tar.gz"
      sha256 "acf7eb53b6b4eeccd23078bda87964048d6862890a7b039eded9a117b531d598"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/infrai/releases/download/v0.119.0/infrai_0.119.0_linux_arm64.tar.gz"
      sha256 "0bb8b1846142d389ad7eb4aa0070394ca1d0b19b3342368bc15b56363ff08926"
    end
    on_intel do
      url "https://github.com/agardenat/infrai/releases/download/v0.119.0/infrai_0.119.0_linux_amd64.tar.gz"
      sha256 "ce3bda31ac6e7389b34f3c9d4de8ba2166eb91da14b6b3e3cad5156053d3af17"
    end
  end

  def install
    bin.install "infrai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/infrai version")
  end
end
