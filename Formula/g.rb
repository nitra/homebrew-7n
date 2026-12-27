class G < Formula
  desc "g CLI - git delta tool"
  homepage "https://git.7n.ai/7n/g"
  version "0.3.1"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/g-release/01a2b766-fc88-77e3-a6fb-cd65711b10b4/g-aarch64-apple-darwin.tar.gz"
      sha256 "476ba30375a10641774b0527a9ce47e63f19bd4b898002c9e75bdadcdf69851f"
    else
      odie "g: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/g-release/01a2b766-fc88-77e3-a6fb-cd65711b10b4/g-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ccd22a116923a8dbbf9bcab22a0fa382c176f3210407ed3b7e3d82e3ec59adf3"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/g-release/01a2b766-fc88-77e3-a6fb-cd65711b10b4/g-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10e90f431234f0ebcb2fd4e38361800e18ade2110971d4ded400a35ab2ceaf41"
    else
      odie "g: this Linux architecture is not supported"
    end
  end
  def install
    bin.install "g" => "g"
  end
  test do
    system "#{bin}/g", "--help"
  end
end
