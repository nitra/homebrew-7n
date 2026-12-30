class LlmQRunner < Formula
  desc "llm-q runner"
  homepage "https://git.7n.ai/7n/llm-q"
  version "0.9.4"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/llm-q-release/01a2c689-a750-7c70-9101-7ff147013dd1/llm-q-runner-aarch64-apple-darwin.tar.gz"
      sha256 "f918317e0c9eddfb9ec66b02e8ca9377c7c12f0354cf413fb9d586ec427777c0"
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
