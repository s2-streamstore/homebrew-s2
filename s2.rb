class S2 < Formula
  desc "CLI for S2"
  homepage "https://s2.dev"
  version "0.60.1"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-apple-darwin.zip"
      sha256 "855f84febe2d5b19ccdcae5f49bfd0d54081170cc130b099c06bee9510bd87ab"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-apple-darwin.zip"
      sha256 "3590391936b7429189b9ecb5948b5278c4b0e83cb4ff7433798054f34b4b3aad"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-unknown-linux-gnu.zip"
      sha256 "39df6be126dcfb637e34500943cd00baea16b7b643664bd4d0f3bd8e2fd33689"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-unknown-linux-gnu.zip"
      sha256 "8ef4b6355453222ebc96fcc90bd9d369d64d5d1f72a666d54ce4a31ec21db9de"
    end
  end

  def install
    bin.install "s2"
  end

  test do
    system "#{bin}/s2", "--version"
  end
end
