class S2 < Formula
  desc "CLI for S2"
  homepage "https://s2.dev"
  version "0.57.0"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-apple-darwin.zip"
      sha256 "ea64655d5b9ddd4ed21c957157a4a80c890566d9c98c92dbf6ff81c80b6b6000"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-apple-darwin.zip"
      sha256 "fa1a8641f4c693f9769f6dc2e3c7adfb2032d03057ce204985375c6b95eb9694"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-unknown-linux-gnu.zip"
      sha256 "63fbfe90f4a52d44aed0ccaed42ac09a6a76aaf34bff1d557798bdd23b6d5471"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-unknown-linux-gnu.zip"
      sha256 "15c5c9aee4b748219f6538875e43e4421c5a100c780fff37853458edbede8639"
    end
  end

  def install
    bin.install "s2"
  end

  test do
    system "#{bin}/s2", "--version"
  end
end
