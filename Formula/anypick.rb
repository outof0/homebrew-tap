class Anypick < Formula
  desc "Native account and proxy manager for AI coding clients"
  homepage "https://github.com/outof0/anypick"
  version "1.2.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/outof0/anypick/releases/download/v1.2.4/anypick-1.2.4-darwin-arm64.tar.gz"
      sha256 "685f9170682cda6d8edf4b7fe1808bfb9664947e98d86569a132956513559e96"
    else
      url "https://github.com/outof0/anypick/releases/download/v1.2.4/anypick-1.2.4-darwin-amd64.tar.gz"
      sha256 "3bef80365c12e0ca18eccdb8de4f3399369ccd1f1843025952e84f0bd88eaede"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/outof0/anypick/releases/download/v1.2.4/anypick-1.2.4-linux-arm64.tar.gz"
      sha256 "fd4eeea60c5ba2e129057a1ea96eb170a08ab1f2d620adc7e4ac31bf919542f5"
    else
      url "https://github.com/outof0/anypick/releases/download/v1.2.4/anypick-1.2.4-linux-amd64.tar.gz"
      sha256 "9d34d43b07c0953d7e648dff7d88cd8a4717c6142f4f193579b6eaa5d34fdb4d"
    end
  end

  def install
    bin.install "anypick"
  end

  test do
    system bin/"anypick", "--version"
  end
end
