class S2 < Formula
  desc "CLI for S2"
  homepage "https://s2.dev"
  version "0.52.0"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-apple-darwin.zip"
      sha256 "a4d58179ede22f670795af4562eff2c8da88ac240d9102bfe83fa54dce2a0742"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-apple-darwin.zip"
      sha256 "0e0f9b872ee41d57319c65f2ab2f8da3c082dd619c26a422438b04bec446b613"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-unknown-linux-gnu.zip"
      sha256 "322497c7301b0784e10e9019cf8f1c301d34cd2580b32abdc07d675b4be15296"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-unknown-linux-gnu.zip"
      sha256 "6f385b0b360d7ca75ed67614b1bc079f888ce4c28b4e87793ebed7f04fb7e957"
    end
  end

  def install
    bin.install "s2"
  end

  test do
    system "#{bin}/s2", "--version"
  end
end
