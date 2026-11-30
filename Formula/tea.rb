class Tea < Formula
  desc "Forgejo-first command-line client"
  homepage "https://git.7n.ai/nitra/tea"
  version "0.24.0"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/darwin-arm64/01a22e6d-8d09-7e30-8f8e-002fe34db725/tea-aarch64-apple-darwin.tar.gz"
      sha256 "24cb0cde47c1215c78cc0601ee9d52e0adc9cd1d6be7ca348ea00e4235a16045"
    else
      odie "tea: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/tea-release/linux-x86-64/01a22dd1-609b-72e0-a640-6a6d65470df0/tea-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8fc0cbb41246ea6e8205a10b403c2e2ee43d5dbc550496499a2a3696cfa8547d"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/linux-arm64/01a22e70-5ca3-7111-82b0-06fdf3ebc21d/tea-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3151f1e13dc1a9e62f172a8d4425e8d1fe1f97401d1134b57ecdb6f1b3617e1e"
    else
      odie "tea: this Linux architecture is not supported"
    end
  end
  def install
    bin.install "tea" => "tea"
  end
  test do
    system "#{bin}/tea", "--help"
  end
end
