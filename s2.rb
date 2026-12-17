class S2 < Formula
  desc "CLI for S2"
  homepage "https://s2.dev"
  version "0.58.0"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-apple-darwin.zip"
      sha256 "41853bcf0c5801cd41e8d3b7a2adda6682fd63797c103a544e98fefb737d0780"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-apple-darwin.zip"
      sha256 "f94b45fa362ced08715ccfef176e91b0ad1007876c287ed8501541a603b2bd5e"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-unknown-linux-gnu.zip"
      sha256 "7837fd36dfa8a0ca25b2e1a704810192793144c6d6e2f4a0674fe9539d7cf84d"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-unknown-linux-gnu.zip"
      sha256 "6dfaad9ff1549f3c91ec00873458339386ce24943f8cd2956fd470bde5d86e4a"
    end
  end

  def install
    bin.install "s2"
  end

  test do
    system "#{bin}/s2", "--version"
  end
end
