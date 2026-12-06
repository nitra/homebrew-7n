class LlmQServer < Formula
  desc "llm-q server"
  homepage "https://git.7n.ai/7n/llm-q"
  version "0.9.1"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/llm-q-release/01a24b73-6f84-7692-af92-7c40531936ee/llm-q-server-aarch64-apple-darwin.tar.gz"
      sha256 "74163a16cd373536915c5e286d51f2d39ae79724f835b56b19b76888686d2c87"
    else
      odie "llm-q-server: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/llm-q-release/01a24b73-6f84-7692-af92-7c40531936ee/llm-q-server-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8aa8eebede4effdb4636a2824727ea407763789007e1cd530a9f7d9e72a9dce2"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/llm-q-release/01a24b73-6f84-7692-af92-7c40531936ee/llm-q-server-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a135f874ae61993041f10c4e1f461925460981e16a0cbefe550872601bd9abb"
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
