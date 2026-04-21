class NilaTunnel < Formula
  desc "A simple command-line tool to make local development easier with clean domains and automatic SSL."
  homepage "https://github.com/b-rajesh/nila-releases"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/b-rajesh/nila-releases/releases/download/v0.8.0/nila-tunnel-aarch64-apple-darwin.tar.xz"
      sha256 "45493474fc2c00309d73268fee75061a6bd167337af112e2d2632c3974132182"
    end
    if Hardware::CPU.intel?
      url "https://github.com/b-rajesh/nila-releases/releases/download/v0.8.0/nila-tunnel-x86_64-apple-darwin.tar.xz"
      sha256 "99e773941c66cdbc22aee70456797832793fbf022fa72a806cd85649e7a2b256"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/b-rajesh/nila-releases/releases/download/v0.8.0/nila-tunnel-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "034a7ae485c7a71bbd47d80eaeb296a8c3c8bfad23d08e612161d9faa9d1e7b3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/b-rajesh/nila-releases/releases/download/v0.8.0/nila-tunnel-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "aaa29bf0a1ac4990a548c594eeaba28cffd237a980e77f92d9f78826e86e8522"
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
