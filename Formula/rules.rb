class Rules < Formula
  desc "CLI еталонних правил і skills @7n/rules"
  homepage "https://git.7n.ai/rules/cli"
  version "1.15.0"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a2cdbf-d883-7450-803d-556641ff8157/rules-cli-aarch64-apple-darwin.tar.gz"
      sha256 "3e324291441d1ab8094feb60cd6f66d5a15947ac2b267d469b798a2ba4f2ffd3"
    else
      odie "rules: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/rules-cli-release/01a2cdbf-d883-7450-803d-556641ff8157/rules-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a7a1d85cc8ab50d44b06a5f087910caf823eb0e0964994278c29c1927577712"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a2cdbf-d883-7450-803d-556641ff8157/rules-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6331fae4f70a5bb483c8ad52f282b1907525870589cf3ed2885435d03886e88f"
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
