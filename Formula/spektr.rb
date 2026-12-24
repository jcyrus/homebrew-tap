class Spektr < Formula
  desc "Blazing-fast TUI utility for cleaning development artifacts"
  homepage "https://github.com/jcyrus/spektr"
  version "0.2.0"
  license "MIT"

  head "https://github.com/jcyrus/spektr.git", branch: "main"

  depends_on "rust" => :build if build.head?

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/spektr/releases/download/v#{version}/spektr-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "cf8d712c5cadc9188ff7308748c08338c8e9da9eb083e1d5ddeb914e74a99050"
    else
      url "https://github.com/jcyrus/spektr/releases/download/v#{version}/spektr-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "dd539546ad016ef031fec46fa53e60cb4b0a3f5e97ae8612c634a002573a7706"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/spektr/releases/download/v#{version}/spektr-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b7ce331d6d734f21b1c2e522dffbdc09930c774a9b979fc59f0f48b538c7cac"
    else
      url "https://github.com/jcyrus/spektr/releases/download/v#{version}/spektr-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "32729fd1efdfc64ab7efa4f41e6033ba246e51b13a799d83b1591da75920418d"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "spektr"
    end
  end

  test do
    assert_match "spektr", shell_output("#{bin}/spektr --help")
  end
end
