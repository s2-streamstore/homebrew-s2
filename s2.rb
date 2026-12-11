class S2 < Formula
  desc "CLI for S2"
  homepage "https://s2.dev"
  version "0.56.1"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-apple-darwin.zip"
      sha256 "ac534700a8c13b45be02fe4d7abf08e150d6d80b5c04c72d3725c03ff67464df"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-apple-darwin.zip"
      sha256 "56358ca71dd850c7fa8cba0a1db78425c5d7156bd7d97b81cb3dca195989a5e8"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-unknown-linux-gnu.zip"
      sha256 "de41ed2cc63ffac11c75e95e5d85d0d88a834a1c230c668cc537838f98256a40"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-unknown-linux-gnu.zip"
      sha256 "8c28eeaf0e0d5ce4365dea4e4e9ece08e04765bfc2778263c8c5c7470fd5117f"
    end
  end

  def install
    bin.install "s2"
  end

  test do
    system "#{bin}/s2", "--version"
  end
end
