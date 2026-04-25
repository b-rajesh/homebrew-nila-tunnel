class NilaTunnel < Formula
  desc "A simple command-line tool to make local development easier with clean domains and automatic SSL."
  homepage "https://github.com/b-rajesh/nila-releases"
  version "0.8.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/b-rajesh/nila-releases/releases/download/v0.8.1/nila-tunnel-aarch64-apple-darwin.tar.xz"
      sha256 "a9ecb69c468521e9edbe4cff9946cc87243b5022d82b2612612dba1d12f69e66"
    end
    if Hardware::CPU.intel?
      url "https://github.com/b-rajesh/nila-releases/releases/download/v0.8.1/nila-tunnel-x86_64-apple-darwin.tar.xz"
      sha256 "18d2ca7a7daddc85f568daaa66a0877edf1873d47119c10d18b36ab7b76b18bd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/b-rajesh/nila-releases/releases/download/v0.8.1/nila-tunnel-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "570035d52b331cd9335945cbee3235fbae2a68faaf59cca2d8d802478c31e2e3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/b-rajesh/nila-releases/releases/download/v0.8.1/nila-tunnel-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9c9de0f19c031080e92bdc64b4e3afb4dbb385b975e8567ec3eb8d05cec501ce"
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
