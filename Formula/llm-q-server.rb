class LlmQServer < Formula
  desc "llm-q server"
  homepage "https://git.7n.ai/7n/llm-q"
  version "0.9.4"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/llm-q-release/01a2c689-a750-7c70-9101-7ff147013dd1/llm-q-server-aarch64-apple-darwin.tar.gz"
      sha256 "484494f8f16bfe11ec7a0f966c01b447cdc75a0744014dcf2150b87cfb19cac6"
    else
      odie "llm-q-server: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/llm-q-release/01a2c689-a750-7c70-9101-7ff147013dd1/llm-q-server-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f35e5fb12d913622348eb5d54c29977693159d257ae67952755fc0758ab0b2c"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/llm-q-release/01a2c689-a750-7c70-9101-7ff147013dd1/llm-q-server-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c1ed187992795adae617e336e6f9480528919ec6d21d6e18e7f9b04acf173a4"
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
