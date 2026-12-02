class Tea < Formula
  desc "Forgejo-first command-line client"
  homepage "https://git.7n.ai/nitra/tea"
  version "0.26.1"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/darwin-arm64/01a236ca-164a-7d93-b3bc-9484fe3ec10d/tea-aarch64-apple-darwin.tar.gz"
      sha256 "c5ab0248d3dba0e94d8c292c965a16a63c3f07dccc102ab01b6444107342318e"
    else
      odie "tea: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/tea-release/linux-x86-64/01a236b9-6567-7ad1-91ce-2bd671707382/tea-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9421b09951254439d9543f00db26f055fb3fda33d95f38f9d894922906605306"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/tea-release/linux-arm64/01a236cf-033c-7181-9aa3-4995aae7317a/tea-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8dbd8153cb6cd752202c3c143e3e6206a98dac91d8da1e3b5ffbb0a730d9f469"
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
