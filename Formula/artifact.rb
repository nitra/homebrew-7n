class Artifact < Formula
  desc "Artifact publisher CLI"
  homepage "https://git.7n.ai/nitra/artifact"
  version "0.13.1"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://7n.ai/artifacts/artifact-release/01a24b9a-223d-74f2-9b40-fabc9e53b920/artifact-aarch64-apple-darwin.tar.gz"
      sha256 "4888f5b5af54c175cdc2f2f8ee51ab1a1a11231bea6fa7bbd3f5dde3615705a6"
    else
      odie "artifact: Intel macOS is not supported"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://7n.ai/artifacts/artifact-release/01a24b9a-223d-74f2-9b40-fabc9e53b920/artifact-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d47b91719673c2059cdebf0122318dce485a06cb1850cf82197d85272f667e7"
    elsif Hardware::CPU.arm?
      url "https://7n.ai/artifacts/artifact-release/01a24b9a-223d-74f2-9b40-fabc9e53b920/artifact-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "39bd8dcb8efdf93ed30bdd57123ff0313320dc49e1c2f3bcc9bef29df4933ea6"
    else
      odie "artifact: this Linux architecture is not supported"
    end
  end
  def install
    bin.install "artifact" => "artifact"
  end
  test do
    system "#{bin}/artifact", "--help"
  end
end
