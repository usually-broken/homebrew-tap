class Lola < Formula
  desc "Agent harness where everything is a plugin"
  homepage "https://github.com/usually-broken/Lola"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.0/lola_v0.3.0_darwin_arm64.tar.gz"
      sha256 "2c6cb0b41e14146cee3e8030d295657a814e9996bd1fdcca3f193ff78f6f7f70"
    end

    on_intel do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.0/lola_v0.3.0_darwin_amd64.tar.gz"
      sha256 "9837a8653ffd422b5e3997c4a6657d7e89f646205d2ba1555ebb25eb3684b3d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.0/lola_v0.3.0_linux_arm64.tar.gz"
      sha256 "78d734b408f46af490367e229452d0944ad4ebac8fbe844c479429245d6191a7"
    end

    on_intel do
      url "https://github.com/usually-broken/Lola/releases/download/v0.3.0/lola_v0.3.0_linux_amd64.tar.gz"
      sha256 "25c3221faeba0df9d3a2a0a1d2dbb1bed93c3044dcaa305000d52040f5ff1502"
    end
  end

  def install
    bin.install "lola"
  end

  test do
    assert_match "lola", shell_output("#{bin}/lola --version")
  end
end
