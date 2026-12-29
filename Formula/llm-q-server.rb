class LlmQServer < Formula
  desc "llm-q server"
  homepage "https://git.7n.ai/7n/llm-q"
  version "0.9.3"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/llm-q-release/01a2c22b-22f9-7e81-a43b-6993fbc5357c/llm-q-server-aarch64-apple-darwin.tar.gz"
      sha256 "15780ec6425ea8d9ca5ec395d4ca7728bc634bad0677ba799333cf46710ca42b"
    else
      odie "llm-q-server: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/llm-q-release/01a2c22b-22f9-7e81-a43b-6993fbc5357c/llm-q-server-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "004449d6960b147bac394069f5fb102b6f0425f601dd91eb7d9c42fdbf8178c4"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/llm-q-release/01a2c22b-22f9-7e81-a43b-6993fbc5357c/llm-q-server-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c46f081dbc0d60cbd18a9fd0ea4186b8d89449ba490dd7bce8d5b546f72888c3"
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
