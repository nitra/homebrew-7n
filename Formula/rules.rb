class Rules < Formula
  desc "CLI еталонних правил і skills @7n/rules"
  homepage "https://git.7n.ai/rules/cli"
  version "1.14.1"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a298c9-bb1b-7073-9241-d5cc9b5e9356/rules-cli-aarch64-apple-darwin.tar.gz"
      sha256 "639fa5f3aa0bcb82351c7d8736f41681788836950837c6c86c8f8c6f9c466331"
    else
      odie "rules: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/rules-cli-release/01a298c9-bb1b-7073-9241-d5cc9b5e9356/rules-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a287dc09522073dc6052d1350264250c1418eda46f387bc9bfa5f9ffc8d1287"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a298c9-bb1b-7073-9241-d5cc9b5e9356/rules-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b9ecce0addbff4c926fb1617a60177ed2b169c3850f0cfa297d1e2c37c8b645"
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
