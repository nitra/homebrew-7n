class Tea < Formula
  desc "Forgejo-first command-line client"
  homepage "https://git.7n.ai/nitra/tea"
  version "0.26.0"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/darwin-arm64/01a2353c-154a-7fe3-beb5-64758e1cf27a/tea-aarch64-apple-darwin.tar.gz"
      sha256 "90eabff838673d10cc00322bd14c943804756d8ae5e30e064803d5ce3757d63a"
    else
      odie "tea: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/tea-release/linux-x86-64/01a234eb-905f-7d33-89f6-8765ef0f2f48/tea-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "54a5929e82fbff5c19f48301ef6c7eeaebbb7f54519508bcd4f6a513d232bd3f"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/linux-arm64/01a2353f-9053-7bb2-a6f6-f0b4a6c50806/tea-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b39e3f50a2d8e0354f386cb931598081452874728020669564a055e611a9ba7"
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
