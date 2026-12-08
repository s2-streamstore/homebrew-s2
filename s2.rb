class S2 < Formula
  desc "CLI for S2"
  homepage "https://s2.dev"
  version "0.55.0"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-apple-darwin.zip"
      sha256 "96398385418744b541cbec41791e509306f50c29f9ad5b077b388b8dc3e7e8cd"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-apple-darwin.zip"
      sha256 "ace0cde313abc2fd40204d3636c5dfba0e0c3bafe10cc07dabf4342df956a778"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-unknown-linux-gnu.zip"
      sha256 "39ce940c2d66b19fe9942e2481efe8c92e699794ffd7ce160c819a25420baade"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-unknown-linux-gnu.zip"
      sha256 "9c6730ca8abf2d99728f32c43ca1a29c997fa58f05f0fd42b1353c04bf702793"
    end
  end

  def install
    bin.install "s2"
  end

  test do
    system "#{bin}/s2", "--version"
  end
end
