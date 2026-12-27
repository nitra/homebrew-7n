class G < Formula
  desc "g CLI - git delta tool"
  homepage "https://git.7n.ai/7n/g"
  version "0.3.0"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/g-release/01a2b682-7280-7373-9c6f-4e14cb7f4807/g-aarch64-apple-darwin.tar.gz"
      sha256 "2ceeef012e1e37837d2c72bbf7be0716a4d9b6f921c2a9cedd86cb55b74ac3ec"
    else
      odie "g: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/g-release/01a2b682-7280-7373-9c6f-4e14cb7f4807/g-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c72cc852ba923f74a9920dcc1709a94e8662feb03f979feb84af458d5280092"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/g-release/01a2b682-7280-7373-9c6f-4e14cb7f4807/g-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d823bf53dc4d34a8b694188aef00dc057149127432e47bbbcc4ccc4160aa13e"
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
