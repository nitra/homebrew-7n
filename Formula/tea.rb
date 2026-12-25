class Tea < Formula
  desc "Forgejo-first command-line client"
  homepage "https://git.7n.ai/nitra/tea"
  version "0.26.3"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/darwin-arm64/01a2ad3b-13b1-70f0-af16-9a09dc38eb2c/tea-aarch64-apple-darwin.tar.gz"
      sha256 "ef2bb325c6f7b170a88fdb1d28a96d46403d46fc85e85fee4c1492d13b9eb52f"
    else
      odie "tea: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/tea-release/linux-x86-64/01a2ad02-429c-7402-bc76-4a48feb33070/tea-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "558c5f5524bd1158ccb2c8f36d46f7ef0f75a0cb605eb2f827e2b1b87417e237"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/linux-arm64/01a2ad3b-26c8-72e2-98b2-6dfd2ebe9c2f/tea-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35048520652e35089f44d20fca06a46a0722794355a9308dd6664a2dcfc24e3b"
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
