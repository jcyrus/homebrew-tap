class Armada < Formula
  desc "Terminal cockpit for Claude Code, Codex and Antigravity sessions"
  homepage "https://github.com/jcyrus/armada"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  head "https://github.com/jcyrus/armada.git", branch: "main"

  depends_on "rust" => :build if build.head?
  depends_on "tmux"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/armada/releases/download/v#{version}/armada-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "365e406c430541aec50cbdcb9cb00ce2a3cba5d1bbf37547da8eb9316d6cb781"
    else
      url "https://github.com/jcyrus/armada/releases/download/v#{version}/armada-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "f830c44b585cfbdba29b28ec77236705c50261dbc1717e99c572d147b9cd90d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jcyrus/armada/releases/download/v#{version}/armada-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b377673954ea2e451db3400164e99c99820352edbf69f099fe53e85e82a2f04"
    else
      url "https://github.com/jcyrus/armada/releases/download/v#{version}/armada-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c89924b9234ee99d04951dfd05b58bffab849407847ad21a7861cd511345643d"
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
