class Lola < Formula
  desc "Agent harness where everything is a plugin"
  homepage "https://github.com/usually-broken/Lola"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.2/lola_v0.3.2_darwin_arm64.tar.gz"
      sha256 "ddaf367972d615c62123e925d48266012c16a3172554f163f6218b6bc10e32d0"
    end

    on_intel do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.2/lola_v0.3.2_darwin_amd64.tar.gz"
      sha256 "40a13bb1597dc67c317c2d5ad0873ba55c7ebb62973f1f4699561fd371bfc30b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.2/lola_v0.3.2_linux_arm64.tar.gz"
      sha256 "624bb76f22e77d1e988d6a3efab4b3b9740f16669bc6f6ea6c53a612ef326453"
    end

    on_intel do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.2/lola_v0.3.2_linux_amd64.tar.gz"
      sha256 "33f1a70466c46546795a794b6e2b57e56d10a7fe8ba94a0936948091d2bf365f"
    end
  end

  def install
    bin.install "lola"
  end

  test do
    assert_match "lola", shell_output("#{bin}/lola --version")
  end
end
