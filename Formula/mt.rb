class Mt < Formula
  desc "mt task graph CLI"
  homepage "https://git.7n.ai/metatask/cli"
  version "0.7.2"
  license "ISC"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/mt-release/01a2553a-5327-7c93-a7fd-1961e7b42acd/mt-aarch64-apple-darwin.tar.gz"
      sha256 "4487a3b62b6e2d6a342780b76c47c33ae2b65dbb2b9fba30d9ff818da59ffabe"
    else
      odie "mt: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/mt-release/01a2553a-5327-7c93-a7fd-1961e7b42acd/mt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc8680974f9d689ec64890947fd3db523ca290167d05ad8f74ca44cee4f514b7"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/mt-release/01a2553a-5327-7c93-a7fd-1961e7b42acd/mt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dbec65333f95d14d28fd9cd6d07957b9a5ae3b8749e6af29da5fcf4d6fd1cede"
    else
      odie "mt: this Linux architecture is not supported"
    end
  end
  def install
    bin.install "mt" => "mt"
  end
  test do
    system "#{bin}/mt", "--help"
  end
end
