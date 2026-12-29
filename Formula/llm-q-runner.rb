class LlmQRunner < Formula
  desc "llm-q runner"
  homepage "https://git.7n.ai/7n/llm-q"
  version "0.9.3"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/llm-q-release/01a2c22b-22f9-7e81-a43b-6993fbc5357c/llm-q-runner-aarch64-apple-darwin.tar.gz"
      sha256 "f6cdf30f4375dbe1a6d451600b793e90c49f18a152a56a9b2fdeab09bf326c0c"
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
