class S2 < Formula
  desc "CLI for S2"
  homepage "https://s2.dev"
  version "0.60.0"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-apple-darwin.zip"
      sha256 "9f150b4e985c28982dabb7de726f632ca952c11ade247f7c27f3c9a49364e1c7"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-apple-darwin.zip"
      sha256 "340197ec9e671178290a5e58aff3b7e6ed842bbc026e7945b2f705a81f0d755d"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-x86_64-unknown-linux-gnu.zip"
      sha256 "a22fc7ee17cbecaeb40a73b6bfd84962e824b203097c252e4cfba49e021a79bc"
    else
      url "https://github.com/s2-streamstore/s2/releases/download/s2-cli-v#{version}/s2-aarch64-unknown-linux-gnu.zip"
      sha256 "bb0a6117af5c1f0523eeadbb02a4e0269c8ed7690f759eb906576070de2a3deb"
    end
  end

  def install
    bin.install "s2"
  end

  test do
    system "#{bin}/s2", "--version"
  end
end
