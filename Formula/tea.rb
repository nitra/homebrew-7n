class Tea < Formula
  desc "Forgejo-first command-line client"
  homepage "https://git.7n.ai/nitra/tea"
  version "0.26.2"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/darwin-arm64/01a24b7f-2232-7203-b6ef-6e7d1ff3c15e/tea-aarch64-apple-darwin.tar.gz"
      sha256 "c12033c10106009667bb842061f7496f0f5a6e2864492d4f93434ef3ec340bac"
    else
      odie "tea: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/tea-release/linux-x86-64/01a24b8b-f8b6-76c2-be02-7420c783b5d3/tea-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "786f9460ff4777899fb20789836d5aa6b8aaa9864e1c6199a06cbb97454747b8"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/linux-arm64/01a24b82-87ff-7de3-9bbc-894def9e6d68/tea-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "678f47ef514b75aed45bf01812ab483de37af8bcc79d921c841322e5bd1d3618"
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
