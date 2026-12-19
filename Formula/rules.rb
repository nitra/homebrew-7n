class Rules < Formula
  desc "CLI еталонних правил і skills @7n/rules"
  homepage "https://git.7n.ai/rules/cli"
  version "1.14.0"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a28fda-0333-7b91-8e3b-21a1a240d619/rules-cli-aarch64-apple-darwin.tar.gz"
      sha256 "991201fbc9f9b47e71bef0ec4ba80e3381147483dac6354c2625eba2ccf71c5c"
    else
      odie "rules: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/rules-cli-release/01a28fda-0333-7b91-8e3b-21a1a240d619/rules-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b726f23a93f2ee2caaa304bd6bffc72e111c4e335c0d151a12e8660140b19285"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a28fda-0333-7b91-8e3b-21a1a240d619/rules-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ccee0b8ece1d1a242d448c160b336f38b359dcc95ef38b07574d540d1c18484"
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
