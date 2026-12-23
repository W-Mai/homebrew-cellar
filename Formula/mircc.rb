class Mircc < Formula
  desc "Dual-mode Rust subset compiler, bundler, and typed binding generator for mirui MRVM/.mirx modules"
  homepage "https://mirui.rs"
  version "0.64.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/W-Mai/mirui/releases/download/v0.64.0/mircc-aarch64-apple-darwin.tar.xz"
      sha256 "58a2f62683be9026b6a7cfea0b1950d22b4a0b87ade73e4bf7b343111c27a55f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/W-Mai/mirui/releases/download/v0.64.0/mircc-x86_64-apple-darwin.tar.xz"
      sha256 "0c949cb9a9a1fa2d4da9988d8458934d1ad869b42bbae7c29f28af806cd8422b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/W-Mai/mirui/releases/download/v0.64.0/mircc-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "024226c7d640eee7ddcfb0b3c03a552cebc6fc6f6df19182fda5e6f40c5fe51c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/W-Mai/mirui/releases/download/v0.64.0/mircc-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "16571c21a2d2f899f99a5f229dd24a34b8d494f0a6d94225f6a3d6e66da2ac86"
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
