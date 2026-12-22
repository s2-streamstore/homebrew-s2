class S2 < Formula
  desc "CLI for S2"
  homepage "https://s2.dev"
  version "0.59.0"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-apple-darwin.zip"
      sha256 "95314c416e9f6495a69552ea40f4aa7560056ce1124c9044b79e9bcd010c2490"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-apple-darwin.zip"
      sha256 "4e3b5a0fd22e1d2b94b3caca896f14a103b366d4137579b052744d5a7f28dd62"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-unknown-linux-gnu.zip"
      sha256 "79dc6ef549f47abe8a8f3c79fa4d590c33693cf84ee1c60a2ee8b1e8fe873d89"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-unknown-linux-gnu.zip"
      sha256 "fc4ea731cbd458cc10e259b05d474a2ccab05d722c949d8ee20bafdf14d0813e"
    end
  end

  def install
    bin.install "s2"
  end

  test do
    system "#{bin}/s2", "--version"
  end
end
