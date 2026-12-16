class S2 < Formula
  desc "CLI for S2"
  homepage "https://s2.dev"
  version "0.57.1"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-apple-darwin.zip"
      sha256 "ccb64338305c3742ea054994ef7666c384116983e46c9585fafd11f85880132d"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-apple-darwin.zip"
      sha256 "a8db162dea5e74a79ce8ed088566bcfca2dba1c0e2ab8390e5f374d7b9d75eae"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-unknown-linux-gnu.zip"
      sha256 "454318fd03db8fd7774c45c5079dd10251ea3c1c965d2e1c15fd4ae94b3ba6cd"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-unknown-linux-gnu.zip"
      sha256 "be46126dbc3bf0ba5c41fce4c318762094f3d6a93960d50f66a3a4841fa82b58"
    end
  end

  def install
    bin.install "s2"
  end

  test do
    system "#{bin}/s2", "--version"
  end
end
