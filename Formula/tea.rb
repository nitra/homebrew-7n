class Tea < Formula
  desc "Forgejo-first command-line client"
  homepage "https://git.7n.ai/nitra/tea"
  version "0.25.0"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/darwin-arm64/01a23068-6a15-7b32-9ead-75e2f0b97430/tea-aarch64-apple-darwin.tar.gz"
      sha256 "a00f3378a24a0e53993cc23d7c33f1379353eff321498cf271785b8327efca1f"
    else
      odie "tea: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/tea-release/linux-x86-64/01a23003-78dc-7a43-a144-89e83c3823c0/tea-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2b7d05290c40d0106870c1c3b31094e5697361df5ecb19afdf0e8e601f962e66"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/linux-arm64/01a2306b-ff2f-7fc3-9512-773647b9184b/tea-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "05ee85f740d5374ea136319a7fb7154305bf791dc92f571373def87f8d647401"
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
