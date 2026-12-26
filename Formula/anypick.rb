class Anypick < Formula
  desc "Native account and proxy manager for AI coding clients"
  homepage "https://github.com/outof0/anypick"
  version "1.2.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/outof0/anypick/releases/download/v1.2.5/anypick-1.2.5-darwin-arm64.tar.gz"
      sha256 "6ea80e640499b5528a7ef88e6a680cd5529ef6f267ada2c1cfd03a806f57d524"
    else
      url "https://github.com/outof0/anypick/releases/download/v1.2.5/anypick-1.2.5-darwin-amd64.tar.gz"
      sha256 "73ef0f7832cb0fd52272905c525635c0fcd8f08145b0248a9526953e869475d6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/outof0/anypick/releases/download/v1.2.5/anypick-1.2.5-linux-arm64.tar.gz"
      sha256 "277dc7647d2a88582f730229f01db7b153de6c3d7039e62d109b30ea0b2750c9"
    else
      url "https://github.com/outof0/anypick/releases/download/v1.2.5/anypick-1.2.5-linux-amd64.tar.gz"
      sha256 "8904b4d24d2a70b525d3ccc67594e797f58c741a7ae64cc191509b7c03cd1b9d"
    end
  end

  def install
    bin.install "anypick"
  end

  test do
    system bin/"anypick", "--version"
  end
end
