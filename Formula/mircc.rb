class Mircc < Formula
  desc "Dual-mode Rust subset compiler, bundler, and typed binding generator for mirui MRVM/.mirx modules"
  homepage "https://mirui.rs"
  version "0.65.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/W-Mai/mirui/releases/download/v0.65.0/mircc-aarch64-apple-darwin.tar.xz"
      sha256 "139b5ad860f80e866c60e8013874ba4fadd8967226ae4e789f39cb3fc1740f64"
    end
    if Hardware::CPU.intel?
      url "https://github.com/W-Mai/mirui/releases/download/v0.65.0/mircc-x86_64-apple-darwin.tar.xz"
      sha256 "79bf87e205648143b1cc4f0c57b80dd290bd4d097ec9f6a3f5bd4b0c9ae866da"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/W-Mai/mirui/releases/download/v0.65.0/mircc-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "16f78da2b952ae677e481411e1d2d8bff756ec30e8a1da4f352fe6ff717e01ff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/W-Mai/mirui/releases/download/v0.65.0/mircc-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "60053368bb4ef05fb9508a95c9a7c079452efd9b85c6e4599550e2a2d3d6e743"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
    if OS.mac? && Hardware::CPU.arm?
      bin.install "mircc"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "mircc"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "mircc"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "mircc"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
