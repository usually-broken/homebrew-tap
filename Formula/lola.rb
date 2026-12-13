class Lola < Formula
  desc "Agent harness where everything is a plugin"
  homepage "https://github.com/usually-broken/Lola"
  version "0.3.3"

  on_macos do
    on_arm do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.3/lola_v0.3.3_darwin_arm64.tar.gz"
      sha256 "95c786416edba92f247889b8ed7e5fae3275599e2b24d5eab743ae1e61b8af9d"
    end

    on_intel do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.3/lola_v0.3.3_darwin_amd64.tar.gz"
      sha256 "d07aa77ff8235077fa0e891ceec2a4b466a189ae61d073553506e00fe9a4b9ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.3/lola_v0.3.3_linux_arm64.tar.gz"
      sha256 "00a87fa263b09fedc44ec58ab4b26da092f43183195fab9d2f4b31435e745814"
    end

    on_intel do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.3/lola_v0.3.3_linux_amd64.tar.gz"
      sha256 "702feb4379620eac73e84fdf5b30881963e22c790942a1ca114fdb0356057623"
    end
  end

  def install
    bin.install "lola"
  end

  test do
    assert_match "lola", shell_output("#{bin}/lola --version")
  end
end
