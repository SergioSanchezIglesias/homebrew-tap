class Gitvm < Formula
  desc "Manage and switch Git identity profiles"
  homepage "https://github.com/SergioSanchezIglesias/gitvm-tui"
  version "0.2.0"
  license "MIT"
  on_macos do
    on_intel do
      url "https://github.com/SergioSanchezIglesias/gitvm-tui/releases/download/v0.2.0/gitvm_0.2.0_darwin_amd64.tar.gz"
      sha256 "0135422c04aaf6d075dcec914fdf465ddd417df233f7f4c7fb824d13f66038e2"
    end
    on_arm do
      url "https://github.com/SergioSanchezIglesias/gitvm-tui/releases/download/v0.2.0/gitvm_0.2.0_darwin_arm64.tar.gz"
      sha256 "0e5cb630d8e347d7efcbc7d8f3d5457c1a96ac3c160b682171e79eeb6f170038"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/SergioSanchezIglesias/gitvm-tui/releases/download/v0.2.0/gitvm_0.2.0_linux_amd64.tar.gz"
      sha256 "6f2d100f06620cae32eeaba8f4bf07a956cc33662bd0d4e617b22da656cc01d0"
    end
    on_arm do
      url "https://github.com/SergioSanchezIglesias/gitvm-tui/releases/download/v0.2.0/gitvm_0.2.0_linux_arm64.tar.gz"
      sha256 "3e28fd9922c80f4fb39b36d0ebdda366d46af9e23cb1aae8d6705fb0ca72e61e"
    end
  end
  depends_on "git"

  def install
    bin.install "gitvm"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/gitvm --help")
    system "#{bin}/gitvm", "--help"
  end
end
