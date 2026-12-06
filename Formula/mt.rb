class Mt < Formula
  desc "mt task graph CLI"
  homepage "https://git.7n.ai/metatask/cli"
  version "0.7.0"
  license "ISC"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/mt-release/01a24a38-1ec0-72b3-8a4b-7da83351ad26/mt-aarch64-apple-darwin.tar.gz"
      sha256 "c2d48290b19637e4517fd108c9a68762f20dee4d43980101281918ea7494cdab"
    else
      odie "mt: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/mt-release/01a24a38-1ec0-72b3-8a4b-7da83351ad26/mt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c73147d6b6956a95927ae1986e5a9def228a81eb42ed647ba8193d2aec783348"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/mt-release/01a24a38-1ec0-72b3-8a4b-7da83351ad26/mt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f2e95ef74e3638420fc41abea518b7ce0cb739fff7cd2b5f597b325057031efd"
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
