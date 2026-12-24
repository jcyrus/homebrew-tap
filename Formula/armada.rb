class Armada < Formula
  desc "Terminal cockpit for Claude Code, Codex and Antigravity sessions"
  homepage "https://github.com/jcyrus/armada"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  head "https://github.com/jcyrus/armada.git", branch: "main"

  depends_on "rust" => :build if build.head?
  depends_on "tmux"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/armada/releases/download/v#{version}/armada-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "019569f4a96f9cfecd92c89ad08f7a1a948fa8480bfcde3924ca31f42c64e688"
    else
      url "https://github.com/jcyrus/armada/releases/download/v#{version}/armada-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "6a534175a989659ef74af2a6b835f16ade21501d21dd4b52f903f363b98a96de"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/armada/releases/download/v#{version}/armada-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7187555063fac5e1db9ee60f6dd869b8542ef0b0fd1d987e05066e4b1ac24c7e"
    else
      url "https://github.com/jcyrus/armada/releases/download/v#{version}/armada-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6b95bf6430959107c0c2b68ba5c943eff3f29ed9c810c3f7af7b9d3cafa5e79c"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "crates/armada-tui")
      system "cargo", "install", *std_cargo_args(path: "crates/armada-hook")
    else
      bin.install "armada", "armada-hook"
    end
  end

  test do
    assert_match "armada #{version}", shell_output("#{bin}/armada --version")
    assert_path_exists bin/"armada-hook"
  end
end
