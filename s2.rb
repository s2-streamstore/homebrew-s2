class S2 < Formula
  desc "CLI for S2"
  homepage "https://s2.dev"
  version "0.58.1"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-apple-darwin.zip"
      sha256 "a09418e5bf03dfb3229498995f5080e3e78919be3c9c89829f71b36b52e0748e"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-apple-darwin.zip"
      sha256 "9c03501c68693013069013563d1f92732d717e290edc8c47aeb91e1fc0018b04"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-unknown-linux-gnu.zip"
      sha256 "35852fb0da3a978dac267ae4e9e17c428d3b315826b9cee31ddc562ea7c21dca"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-unknown-linux-gnu.zip"
      sha256 "92b14f872d4167e835d51537ae315975d5da92e124296e1318f4dac6eb7285dd"
    end
  end

  def install
    bin.install "s2"
  end

  test do
    system "#{bin}/s2", "--version"
  end
end
