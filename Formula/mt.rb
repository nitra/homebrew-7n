class Mt < Formula
  desc "mt task graph CLI"
  homepage "https://git.7n.ai/metatask/cli"
  version "0.7.1"
  license "ISC"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/mt-release/01a24aaf-f372-7e13-bb3c-d7910891634b/mt-aarch64-apple-darwin.tar.gz"
      sha256 "4026eef369094552eb89705f93f87629a43b5802bdd9acc71c02c7295f5c4342"
    else
      odie "mt: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/mt-release/01a24aaf-f372-7e13-bb3c-d7910891634b/mt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99aa307cd67cec29f030f844df08368c0ec7bf13914d53f54a42774eb3cf8c29"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/mt-release/01a24aaf-f372-7e13-bb3c-d7910891634b/mt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2d18041f8f546623af124132ff38bc4b1d416c74858859c144cddaea269641a9"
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
