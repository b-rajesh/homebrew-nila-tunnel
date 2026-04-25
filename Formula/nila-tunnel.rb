class NilaTunnel < Formula
  desc "A simple command-line tool to make local development easier with clean domains and automatic SSL."
  homepage "https://github.com/b-rajesh/nila-releases"
  version "0.8.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/b-rajesh/nila-releases/releases/download/v0.8.1/nila-tunnel-aarch64-apple-darwin.tar.xz"
      sha256 "5ff2d98bbdf5795b1d05df99f7f7f0f9acca23e8b4b31135bc4420b7d3777734"
    end
    if Hardware::CPU.intel?
      url "https://github.com/b-rajesh/nila-releases/releases/download/v0.8.1/nila-tunnel-x86_64-apple-darwin.tar.xz"
      sha256 "cd8cb3bb1af6bfba827de0df6a3792b735c7c701c531e863ea3a69a84cb383ea"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/b-rajesh/nila-releases/releases/download/v0.8.1/nila-tunnel-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "826563d76b44f22717e90fad17ac8cf7dd8d77f52de6ff16ce94b26446e40503"
    end
    if Hardware::CPU.intel?
      url "https://github.com/b-rajesh/nila-releases/releases/download/v0.8.1/nila-tunnel-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fe569346eef47cf31d5d0601ffb305baad4bf1f8061d72f40133451fd34157d5"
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
