class LlmQRunner < Formula
  desc "llm-q runner"
  homepage "https://git.7n.ai/7n/llm-q"
  version "0.9.0"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/llm-q-release/01a249b9-ef6c-7ac1-8618-c784e5b3a0fa/llm-q-runner-aarch64-apple-darwin.tar.gz"
      sha256 "4a1581802b2e16e081e114a8ea9f0475d11ea9ef9033bfa3a4a018390cac9200"
    else
      odie "llm-q-runner: Intel macOS is not supported"
    end
  end
  on_linux do
    odie "llm-q-runner: Linux is not supported"
  end
  def install
    bin.install "runner" => "llm-q-runner"
  end
  test do
    system "#{bin}/llm-q-runner", "--help"
  end
end
