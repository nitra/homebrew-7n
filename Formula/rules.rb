class Rules < Formula
  desc "CLI еталонних правил і skills @7n/rules"
  homepage "https://git.7n.ai/rules/cli"
  version "1.12.0"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a244e3-4d94-7eb0-bd07-6c73a8517076/rules-cli-aarch64-apple-darwin.tar.gz"
      sha256 "eb2042f13df860ca7ba499814330403ca1a3ea49a62df6152bf540d86917ff0a"
    else
      odie "rules: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/rules-cli-release/01a244e3-4d94-7eb0-bd07-6c73a8517076/rules-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac70542558c223892f4da9ce6e5b61642961d05e99c0a1ec924fa40388079a72"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a244e3-4d94-7eb0-bd07-6c73a8517076/rules-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "076c52e12fc1825ae9417524347215acd9f3bc8880f3362f3d7df980ce8c0b38"
    else
      odie "rules: this Linux architecture is not supported"
    end
  end
  def install
    bin.install "rules-cli" => "rules"
  end
  test do
    system "#{bin}/rules", "--help"
  end
end
