class Artifact < Formula
  desc "Artifact publisher CLI"
  homepage "https://git.7n.ai/nitra/artifact"
  version "0.13.0"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/artifact-release/01a22e72-b6df-78c2-a493-ad63d9dbd232/artifact-aarch64-apple-darwin.tar.gz"
      sha256 "8e42bc2fc53136b3f393f6c586095e1104d69e6f8c6d1c4fe6cb75e3a5a65a57"
    else
      odie "artifact: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/artifact-release/01a22e72-b6df-78c2-a493-ad63d9dbd232/artifact-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e7c73c8b9178863af4604a152ad792c407a33b518b43b9bc32e3891bf0797c4"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/artifact-release/01a22e72-b6df-78c2-a493-ad63d9dbd232/artifact-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "03aa95d8d71f4686bc0350dc3c518d9212d055499ce27c337f1ee0ef1319b8bc"
    else
      odie "artifact: this Linux architecture is not supported"
    end
  end
  def install
    bin.install "artifact" => "artifact"
  end
  test do
    system "#{bin}/artifact", "--help"
  end
end
