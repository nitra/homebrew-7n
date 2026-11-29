class Tea < Formula
  desc "Forgejo-first command-line client"
  homepage "https://git.7n.ai/nitra/tea"
  version "0.23.3"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/darwin-arm64/01a227b6-67e1-7af1-b8b5-45e171c46e77/tea-aarch64-apple-darwin.tar.gz"
      sha256 "3f614e551e5aec8c53d46fba293aaba9862cfbcb0ec6c78515308cfffd598963"
    else
      odie "tea: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/tea-release/linux-x86-64/01a226c9-98af-7902-9523-5cbaa25cea76/tea-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3181053efe6a10c865bd76fa2bb5b63006cd4b4c87595e5592ea468b47bfbb3"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/linux-arm64/01a227b9-51ea-7d51-b2e2-e9adf699be15/tea-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a8ac3b3e7215a1e46c8bac55ca7cc3a2beb1eaf1dcfaa7ef3efd18f66aeec473"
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
