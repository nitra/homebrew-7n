class Rules < Formula
  desc "CLI еталонних правил і skills @7n/rules"
  homepage "https://git.7n.ai/rules/cli"
  version "1.13.0"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a254eb-934a-76f1-b0b1-bc6756338ea7/rules-cli-aarch64-apple-darwin.tar.gz"
      sha256 "c83efd1ffb997472bd69f05b9edcceef3888eedcbc6ac1744c0d84b5e9e1633b"
    else
      odie "rules: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/rules-cli-release/01a254eb-934a-76f1-b0b1-bc6756338ea7/rules-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6555af5420be7166e6bba8259fee002f2964f51ce60308232a5b8f67e386491d"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a254eb-934a-76f1-b0b1-bc6756338ea7/rules-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d98920e39975a7af9e06070dd505f00f5eeb4c9749fa75a15d9c9c0962f28611"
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
