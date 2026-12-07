class G < Formula
  desc "g CLI - git delta tool"
  homepage "https://git.7n.ai/7n/g"
  version "0.2.8"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/g-release/01a25096-e48c-7711-870a-46dca134a6b3/g-aarch64-apple-darwin.tar.gz"
      sha256 "81c77046706808fd53fc130a72cc97e6440ea4b54b9d67f3a753fa5353f43683"
    else
      odie "g: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/g-release/01a25096-e48c-7711-870a-46dca134a6b3/g-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "26c83120de28cccaf2afaa602d2eb65c9dc8f656f645e77e7348293c0c6d352c"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/g-release/01a25096-e48c-7711-870a-46dca134a6b3/g-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8599c63fc8556863472b7ea21b886f3e22e2668644ac3858e1b253f1c898def3"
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
