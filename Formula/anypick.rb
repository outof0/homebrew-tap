class Anypick < Formula
  desc "Native account and proxy manager for AI coding clients"
  homepage "https://github.com/outof0/anypick"
  version "1.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/outof0/anypick/releases/download/v1.2.3/anypick-1.2.3-darwin-arm64.tar.gz"
      sha256 "67c9005c1376a185704f636d85cbe6e694dd57d863675e08a19b28a9b8d54af0"
    else
      url "https://github.com/outof0/anypick/releases/download/v1.2.3/anypick-1.2.3-darwin-amd64.tar.gz"
      sha256 "f95fa9979c752424c1b786f26cd0af05a2f099da08f81a5340ac0498312eeff5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/outof0/anypick/releases/download/v1.2.3/anypick-1.2.3-linux-arm64.tar.gz"
      sha256 "692dec052eacc2edbd16d332ecbd00e8e71416e2b0a0d60414e7dfc320556847"
    else
      url "https://github.com/outof0/anypick/releases/download/v1.2.3/anypick-1.2.3-linux-amd64.tar.gz"
      sha256 "13f30f7493d18fa1a09261c1fdac9b3128722988b99e7a229f000bb0c2d0067a"
    end
  end

  def install
    bin.install "anypick"
  end

  test do
    system bin/"anypick", "--version"
  end
end
