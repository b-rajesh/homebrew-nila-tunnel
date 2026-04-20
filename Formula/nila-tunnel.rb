class NilaTunnel < Formula
  desc "A simple command-line tool to make local development easier with clean domains and automatic SSL."
  homepage "https://github.com/b-rajesh/nila-tunnel"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/b-rajesh/nila-tunnel/releases/download/v0.8.0/nila-tunnel-aarch64-apple-darwin.tar.xz"
      sha256 "072498c6690150887d2c7c9cb1eda45c3502ff1b8634a67d17ff4a28a3cd331e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/b-rajesh/nila-tunnel/releases/download/v0.8.0/nila-tunnel-x86_64-apple-darwin.tar.xz"
      sha256 "7960ff7b79800309874e0be9cbbbe14f566d6f1f33bcf2d49c5073e5f3863581"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/b-rajesh/nila-tunnel/releases/download/v0.8.0/nila-tunnel-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "889c25a84bd9f22058e61931c0d18760098ec329f109115b022cd6c3b618e3db"
    end
    if Hardware::CPU.intel?
      url "https://github.com/b-rajesh/nila-tunnel/releases/download/v0.8.0/nila-tunnel-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1ee0907dbd7745c0d681605423624cfde64172836846430a785eee87fda9d68f"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    bin.install "nila-tunnel" if OS.mac? && Hardware::CPU.arm?
    bin.install "nila-tunnel" if OS.mac? && Hardware::CPU.intel?
    bin.install "nila-tunnel" if OS.linux? && Hardware::CPU.arm?
    bin.install "nila-tunnel" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
