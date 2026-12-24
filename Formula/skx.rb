class Skx < Formula
  desc "Manage AI agent skills in one place and sync them to every agent"
  homepage "https://github.com/jcyrus/skx"
  version "0.2.0"
  license "MIT"

  head "https://github.com/jcyrus/skx.git", branch: "main"

  depends_on "rust" => :build if build.head?

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/skx/releases/download/v#{version}/skx-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "bb3db1b11b145d757598ccd3c5384a376708af702bff96a53af4d147f777ac8c"
    else
      url "https://github.com/jcyrus/skx/releases/download/v#{version}/skx-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "721ce692f3a1c7b39f331b56eff4c45c3467df616381e52bbcd9fe8187c855ef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/skx/releases/download/v#{version}/skx-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "62f377b9be20edb8d314a08247a4559f5cbe632a722ab2d9a5fcd41cf2cf8b77"
    else
      url "https://github.com/jcyrus/skx/releases/download/v#{version}/skx-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b878200aa78741a2d5aee47274f2b1225ff1ce3ad9da715543a5f03b55b2d6f4"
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
