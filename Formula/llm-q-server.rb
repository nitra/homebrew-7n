class LlmQServer < Formula
  desc "llm-q server"
  homepage "https://git.7n.ai/7n/llm-q"
  version "0.9.2"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/llm-q-release/01a260b2-5fcd-7600-8020-47dc25fa6734/llm-q-server-aarch64-apple-darwin.tar.gz"
      sha256 "e536678912ece6cee45a14800ddfb35e09bfe4a817783a96fabcc77f356abeb2"
    else
      odie "llm-q-server: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/llm-q-release/01a260b2-5fcd-7600-8020-47dc25fa6734/llm-q-server-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c729d27b29d6db5644a78f17afe6b46f4d3bd83c4b99c92795926942fa16c4a5"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/llm-q-release/01a260b2-5fcd-7600-8020-47dc25fa6734/llm-q-server-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0288b1e2492ee4d34dec9ca605183b2a1f270914d10d7017afbf3fccd019cac"
    else
      odie "llm-q-server: this Linux architecture is not supported"
    end
  end
  def install
    bin.install "server" => "llm-q-server"
  end
  test do
    system "#{bin}/llm-q-server", "--help"
  end
end
