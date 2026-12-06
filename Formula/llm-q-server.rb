class LlmQServer < Formula
  desc "llm-q server"
  homepage "https://git.7n.ai/7n/llm-q"
  version "0.9.0"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/llm-q-release/01a249b9-ef6c-7ac1-8618-c784e5b3a0fa/llm-q-server-aarch64-apple-darwin.tar.gz"
      sha256 "7ef1199c345dd82bf7bca75f6dc309a889c1b87532f4fe2cfc9cbf604546fe42"
    else
      odie "llm-q-server: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/llm-q-release/01a249b9-ef6c-7ac1-8618-c784e5b3a0fa/llm-q-server-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3de69055fa516f158c74c3f7810fd0d4580dc22f13cc0c9c2dc2620ccc280cd2"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/llm-q-release/01a249b9-ef6c-7ac1-8618-c784e5b3a0fa/llm-q-server-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b27ef64e0094e9cac1a1e0c0a55e1a62969796a29361bd9fa34c7fe240563505"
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
