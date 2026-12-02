class Rules < Formula
  desc "CLI еталонних правил і skills @7n/rules"
  homepage "https://git.7n.ai/7n/rules"
  version "1.11.0"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a23555-19d3-72b3-8a9e-f882ac7ac500/rules-cli-aarch64-apple-darwin.tar.gz"
      sha256 "bbd12828b073e44dfd55d75ffd2fc395f599268f22230bdffaf1c2c516263c0c"
    else
      odie "rules: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/rules-cli-release/01a23555-19d3-72b3-8a9e-f882ac7ac500/rules-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6a6d1e4411d8cbdaf269f0f7263635d9d0bdd42cf6da2f858d938dbb1023bc01"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/rules-cli-release/01a23555-19d3-72b3-8a9e-f882ac7ac500/rules-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "406e061fe1bf17504ebe92fdc9b7549e60318075f072033f2d287450e83fad34"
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
