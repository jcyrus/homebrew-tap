class Skx < Formula
  desc "Manage AI agent skills in one place and sync them to every agent"
  homepage "https://github.com/jcyrus/skx"
  version "0.1.0"
  license "MIT"

  head "https://github.com/jcyrus/skx.git", branch: "main"

  depends_on "rust" => :build if build.head?

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/skx/releases/download/v#{version}/skx-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "dfdf37039cfa03bb99517e040ca8d47dd7c04820fa06fa9ba76e387f06744b5f"
    else
      url "https://github.com/jcyrus/skx/releases/download/v#{version}/skx-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "c011a7070a27644eee7b50fa77f117516988cbfca12a49eebc7c508ff12330ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/skx/releases/download/v#{version}/skx-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "63347df8e5718b8bc2127515b9df1e72d6cbf20d5b08cf34790c38d0baf558d0"
    else
      url "https://github.com/jcyrus/skx/releases/download/v#{version}/skx-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5a7c76811783c13a5ae69fb013da96ae8674a740ded70b65473899a403c6338e"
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
