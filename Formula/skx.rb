class Skx < Formula
  desc "Manage AI agent skills in one place and sync them to every agent"
  homepage "https://github.com/jcyrus/skx"
  version "0.3.0"
  license "MIT"

  head "https://github.com/jcyrus/skx.git", branch: "main"

  depends_on "rust" => :build if build.head?

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/skx/releases/download/v#{version}/skx-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "3df47c4af50dd828ff46ffce271777c959f3c8008c53c2bbc0dc287064eb03a3"
    else
      url "https://github.com/jcyrus/skx/releases/download/v#{version}/skx-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "236cbc5f62e5079612a420a8844f07b9bb98942f880e5ee24042f48009009a80"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/skx/releases/download/v#{version}/skx-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4c680a21c6b2227916820ae1e2f92a27dbcd474dda88e9f017d525743e0ac5ba"
    else
      url "https://github.com/jcyrus/skx/releases/download/v#{version}/skx-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "45ca31713398dd1b028ccb681428335af3f2e3f2217407ad06b1bd9060687f95"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "crates/skx_cli")
    else
      bin.install "skx"
    end
  end

  test do
    assert_match "skx #{version}", shell_output("#{bin}/skx --version")
  end
end
