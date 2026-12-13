class Lola < Formula
  desc "Agent harness where everything is a plugin"
  homepage "https://github.com/usually-broken/Lola"
  version "0.3.4"

  on_macos do
    on_arm do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.4/lola_v0.3.4_darwin_arm64.tar.gz"
      sha256 "5822c914b6889056be0f485c073efa925d119e41b97c2249b24df9364053175d"
    end

    on_intel do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.4/lola_v0.3.4_darwin_amd64.tar.gz"
      sha256 "7df68ecbfaa302a70bfdbc2e846971c1b2e1158c0e95a794fb340f22f5f511a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.4/lola_v0.3.4_linux_arm64.tar.gz"
      sha256 "eea1b79540dc8377c03fa3d0602765b0f1217aa27fd0380bd1ecebbb742dfb7c"
    end

    on_intel do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.4/lola_v0.3.4_linux_amd64.tar.gz"
      sha256 "89f862ed6124cfd350db7b3ba897d1f6becf8914ab9346b3589331dd9c959f07"
    end
  end

  def install
    bin.install "lola"
  end

  test do
    assert_match "lola", shell_output("#{bin}/lola --version")
  end
end
