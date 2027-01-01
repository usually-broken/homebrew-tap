class Lola < Formula
  desc "Agent harness where everything is a plugin"
  homepage "https://github.com/usually-broken/Lola"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/usually-broken/Lola/releases/download/v0.4.0/lola_v0.4.0_darwin_arm64.tar.gz"
      sha256 "088447587af45003770d2d3abb74842cbf724528707d02c5e51f5c730bc92c97"
    end

    on_intel do
      url "https://github.com/usually-broken/Lola/releases/download/v0.4.0/lola_v0.4.0_darwin_amd64.tar.gz"
      sha256 "fd9b2e38a6311ca4c09495fcb6b4bea5b20029232f4ba2afb1b6300a39755323"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/usually-broken/Lola/releases/download/v0.4.0/lola_v0.4.0_linux_arm64.tar.gz"
      sha256 "c12f7b43a8f7efec9aa08fa4db071ba72bb2da3cb6261546c82d100c02271aee"
    end

    on_intel do
      url "https://github.com/usually-broken/Lola/releases/download/v0.4.0/lola_v0.4.0_linux_amd64.tar.gz"
      sha256 "4c4b04b6abcb81b950439e51a1311b55fad5b711bb28dbf2bd8b10af428be12e"
    end
  end

  def install
    bin.install "lola"
  end

  test do
    assert_match "lola", shell_output("#{bin}/lola --version")
  end
end
