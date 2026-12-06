class G < Formula
  desc "g CLI - git delta tool"
  homepage "https://git.7n.ai/7n/g"
  version "0.2.6"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/g-release/01a24a6d-e4ad-7a30-b0cc-f894525f1007/g-aarch64-apple-darwin.tar.gz"
      sha256 "abc0eda277ec72995581fbdf3facaa6a18b07706206222e4919b0487fce90d0b"
    else
      odie "g: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/g-release/01a24a6d-e4ad-7a30-b0cc-f894525f1007/g-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e5d76c0a0067541d4b37c9d697533aa4b369d4eaac2403a30bc300c5db904ee"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/g-release/01a24a6d-e4ad-7a30-b0cc-f894525f1007/g-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b3b7a00c1dd494e2dbff7d70a247d7a567774f0ccee25ee278ef08475ad0f87"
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
