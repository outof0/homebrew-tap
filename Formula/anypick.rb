class Anypick < Formula
  desc "Native account and proxy manager for AI coding clients"
  homepage "https://github.com/outof0/anypick"
  version "1.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/outof0/anypick/releases/download/v1.3.0/anypick-1.3.0-darwin-arm64.tar.gz"
      sha256 "61a56d14c1c46e623d166712c7aa27a47a6e3d83773efae5d68d61b4a45f7340"
    else
      url "https://github.com/outof0/anypick/releases/download/v1.3.0/anypick-1.3.0-darwin-amd64.tar.gz"
      sha256 "02583dfd40f295f2796a60473602d3bfb7be1f35a2f99cd4bb50e5dffecd641e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/outof0/anypick/releases/download/v1.3.0/anypick-1.3.0-linux-arm64.tar.gz"
      sha256 "9abeeb074db94a248d6023ed1aa7940135d797178e2f7426603b6c1d989f3042"
    else
      url "https://github.com/outof0/anypick/releases/download/v1.3.0/anypick-1.3.0-linux-amd64.tar.gz"
      sha256 "6605e0f53b025fca61482734daf864fbad7ac0fca09ce56a5946a74e702a5f13"
    end
  end

  def install
    bin.install "anypick"
  end

  test do
    system bin/"anypick", "--version"
  end
end
