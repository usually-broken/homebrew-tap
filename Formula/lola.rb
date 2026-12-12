class Lola < Formula
  desc "Agent harness where everything is a plugin"
  homepage "https://github.com/usually-broken/Lola"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.1/lola_v0.3.1_darwin_arm64.tar.gz"
      sha256 "7fff51a7f2c04a059fe0478e55c08bffe056f176b4aa0ce6b8b49ad5252d2235"
    end

    on_intel do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.1/lola_v0.3.1_darwin_amd64.tar.gz"
      sha256 "6cfad8c9b0e17a70f8d980acbb0725b4a92c5019a2d0e36b0a15b17038c93b4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.1/lola_v0.3.1_linux_arm64.tar.gz"
      sha256 "3f939031d7a470eb74b79f604d27d0a653fc9553031daf8133409d1c422baee8"
    end

    on_intel do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.1/lola_v0.3.1_linux_amd64.tar.gz"
      sha256 "f761c5fcfb154c9d56bec50510deabc12b6d253486cfe60bbd51ae8286ee5b9d"
    end
  end

  def install
    bin.install "lola"
  end

  test do
    assert_match "lola", shell_output("#{bin}/lola --version")
  end
end
