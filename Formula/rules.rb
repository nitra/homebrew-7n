class Rules < Formula
  desc "CLI еталонних правил і skills @7n/rules"
  homepage "https://git.7n.ai/7n/rules"
  version "1.10.1"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a222f4-4786-7190-9d92-d5bd7775c721/rules-cli-aarch64-apple-darwin.tar.gz"
      sha256 "d8055775fa828157d95c9cf946fab1b2397eb4f3904bbdf93c31abb6555177ae"
    else
      odie "rules: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/rules-cli-release/01a222f4-4786-7190-9d92-d5bd7775c721/rules-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19c67ef693630bcdb353421131192304669d3c03aa8bc0e11cf75aded96c1faf"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a222f4-4786-7190-9d92-d5bd7775c721/rules-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f304de79377da1f7c9c8bfc962fb892e395ef5d2790449f8125f4f8d1eec1c4"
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
