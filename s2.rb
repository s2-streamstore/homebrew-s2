class S2 < Formula
  desc "CLI for S2"
  homepage "https://s2.dev"
  version "0.54.0"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-apple-darwin.zip"
      sha256 "957b12b94eeb7f158854b1573115fce3ca98b750b8a702c29ebd4cd96e108454"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-apple-darwin.zip"
      sha256 "1b3f367fe2b0dd148004d4c5cdccc7e2051ac33af6867e1cb363318203187b55"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-unknown-linux-gnu.zip"
      sha256 "3283fb7524f26cfb76e1fa7325a5ba2e8721c67fabfca87ea3761eef96683529"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-unknown-linux-gnu.zip"
      sha256 "b367ac9e62372d7d4b4c2ebe939cc6b2286561f0b8f39b4f970626f515bda678"
    end
  end

  def install
    bin.install "s2"
  end

  test do
    system "#{bin}/s2", "--version"
  end
end
