# ghostwire has been renamed to zerodrop.
# This formula is a one-time migration shim so that `brew upgrade ghostwire`
# delivers the renamed binary. New installs should use: brew install zerodrop
class Ghostwire < Formula
  desc "Renamed to zerodrop — secure, ephemeral TUI chat client"
  homepage "https://github.com/jcyrus/zerodrop"
  version "0.7.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/jcyrus/zerodrop/releases/download/v#{version}/zerodrop-darwin-amd64"
      sha256 "4fa853f7a990e8e41e155d4e79f48106fbdb39dd7b02990046dbc40b69cf89a5"
    elsif Hardware::CPU.arm?
      url "https://github.com/jcyrus/zerodrop/releases/download/v#{version}/zerodrop-darwin-arm64"
      sha256 "5a97f6c77f44d2abd6f4b0009631365870b8a9a2b2bf2b68892ded86039c5077"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/jcyrus/zerodrop/releases/download/v#{version}/zerodrop-linux-amd64"
      sha256 "2ba945502a030ed9b60bc621d2f8df3f3c8c572e048b550e3f7064f027456021"
    end
  end

  def install
    binary = Dir["zerodrop-*"]
      .find { |file| File.file?(file) }
    odie "zerodrop binary not found in release artifact" if binary.nil?

    bin.install binary => "zerodrop"
    bin.install_symlink "zerodrop" => "ghostwire"
  end

  test do
    system "#{bin}/zerodrop", "--version"
  end
end
