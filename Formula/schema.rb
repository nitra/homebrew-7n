class Schema < Formula
  desc "Ory-authenticated publisher for Apicurio Registry JSON schemas"
  homepage "https://schema.7n.ai/"
  version "0.2.3"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/schema-release/01a24c61-0017-7101-b877-42d21bc53ead/schema-aarch64-apple-darwin.tar.gz"
      sha256 "196714f1080b9dab38240a3a674b3d111412cb342f01088c27f5c1cb19e9b6ac"
    else
      odie "schema: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/schema-release/01a24c61-0017-7101-b877-42d21bc53ead/schema-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "977e400d3b9a9d1acb18fdaca7ad92ed806945bb072db7055bbd2a81ba95e181"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/schema-release/01a24c61-0017-7101-b877-42d21bc53ead/schema-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0791558717fec024f0c8042877af3bf56839d7240022d2038969e2c42d0f059"
    else
      odie "schema: this Linux architecture is not supported"
    end
  end
  def install
    bin.install "schema" => "schema"
  end
  test do
    system "#{bin}/schema", "--help"
  end
end
