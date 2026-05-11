class Tfl < Formula
  desc "Terminal file explorer with vim-style navigation and rich file previews"
  homepage "https://github.com/i-doll/tfl"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/i-doll/tfl/releases/download/v0.7.1/tfl-v0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "8350210134600579ea48f4766fb11f49d43ec8662e91f9adde3df480b6ceeca0"
    end
    on_intel do
      url "https://github.com/i-doll/tfl/releases/download/v0.7.1/tfl-v0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "2ee7e0a2c2d7351ed7bef385c36038d09190705baed5e88c9ced3ae5e6e40476"
    end
  end

#  on_linux do
#    on_intel do
#      url "https://github.com/i-doll/tfl/releases/download/v0.7.1/tfl-v0.7.1-x86_64-unknown-linux-gnu.tar.gz"
#      sha256 "0567240490b427907face42b67e01d49184a71272fc282df4262a56ed28d0bb2"
#    end
#  end

  def install
    bin.install "tfl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tfl --version")
  end
end
