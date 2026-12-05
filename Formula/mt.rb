class Mt < Formula
  desc "mt task graph CLI"
  homepage "https://git.7n.ai/metatask/cli"
  version "0.6.0"
  license "ISC"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/mt-release/01a2449d-6546-7f02-b0eb-f517686a2be3/mt-aarch64-apple-darwin.tar.gz"
      sha256 "6b3d40cfa02e9b89b1d007db5d21af5d7b119baa75e14b636bfd05229e0299bc"
    else
      odie "mt: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/mt-release/01a2449d-6546-7f02-b0eb-f517686a2be3/mt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "21b9f53513dffa79021ba8d82c355a74599dd707a56a6bf27a65f818f51c6cce"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/mt-release/01a2449d-6546-7f02-b0eb-f517686a2be3/mt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a421df4e333800f232319973ed533db013802d1b8a3ef27704bde1b160e3e87f"
    else
      odie "mt: this Linux architecture is not supported"
    end
  end
  def install
    bin.install "mt" => "mt"
  end
  test do
    system "#{bin}/mt", "--help"
  end
end
