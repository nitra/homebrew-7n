class G < Formula
  desc "g CLI - git delta tool"
  homepage "https://git.7n.ai/7n/g"
  version "0.2.7"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/g-release/01a24fcf-e016-7621-8e42-bb0c19c8eb68/g-aarch64-apple-darwin.tar.gz"
      sha256 "157572e3140e686cdc4fe998688bf34c69f31b03775faa7cfef53a132cf80a2e"
    else
      odie "g: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/g-release/01a24fcf-e016-7621-8e42-bb0c19c8eb68/g-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a0fc9f48844f6dc4581824697973270082f394da49a88f91f6078d7ae96785cd"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/g-release/01a24fcf-e016-7621-8e42-bb0c19c8eb68/g-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67dd5ec7acc09b51f942d907b475d64983274595209c4cac091bff50c605e9fa"
    else
      odie "g: this Linux architecture is not supported"
    end
  end
  def install
    bin.install "g" => "g"
  end
  test do
    system "#{bin}/g", "--help"
  end
end
