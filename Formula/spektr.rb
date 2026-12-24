class Spektr < Formula
  desc "Blazing-fast TUI utility for cleaning development artifacts"
  homepage "https://github.com/jcyrus/spektr"
  version "0.3.0"
  license "MIT"

  head "https://github.com/jcyrus/spektr.git", branch: "main"

  depends_on "rust" => :build if build.head?

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/spektr/releases/download/v#{version}/spektr-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "cff7abeaaf826a5e36441d7e0b75330868599db2ea4dcc7a8f628d77706200c9"
    else
      url "https://github.com/jcyrus/spektr/releases/download/v#{version}/spektr-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "9243a53c4083d16e56e5d2295cc930e03092630acd5b345d8a19d98f6ba8c396"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/spektr/releases/download/v#{version}/spektr-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a039aecc54d57ed20ed34c6a38b2b2ca79109c595b5b779f33bb5ca9b0a85b71"
    else
      url "https://github.com/jcyrus/spektr/releases/download/v#{version}/spektr-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "391e888433e58fe12233e35885b2545b6b89ca9e5727b56cce583fdb24d11be7"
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
