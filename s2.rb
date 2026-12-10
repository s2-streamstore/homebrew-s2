class S2 < Formula
  desc "CLI for S2"
  homepage "https://s2.dev"
  version "0.56.0"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-apple-darwin.zip"
      sha256 "8eec08a93ab3bdcb7f0073383582e28a671f28c6142841b3ddc6d80f8209b4ea"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-apple-darwin.zip"
      sha256 "83c27bef8542eac2ef8c37fd56a8bb018278f2b190e1f908195d1edc09d518a4"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-unknown-linux-gnu.zip"
      sha256 "542f4a4a467fea7d109fc0c0a34155a7a28aeef2890c62b5c3f53d765eeda446"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-unknown-linux-gnu.zip"
      sha256 "4a36db1849a2ab578c4eba0ca584b66b4b5ed9f40d3055604ce59d1c0d158eeb"
    end
  end

  def install
    bin.install "s2"
  end

  test do
    system "#{bin}/s2", "--version"
  end
end
