class Mircc < Formula
  desc "Dual-mode Rust subset compiler, bundler, and typed binding generator for mirui MRVM/.mirx modules"
  homepage "https://mirui.rs"
  version "0.66.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/W-Mai/mirui/releases/download/v0.66.0/mircc-aarch64-apple-darwin.tar.xz"
      sha256 "6c661ea4595d1f08ef44eb1d83761f2c845e8504ff62d683f0b80ba439280b5d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/W-Mai/mirui/releases/download/v0.66.0/mircc-x86_64-apple-darwin.tar.xz"
      sha256 "c5519343b639054987adb63708a6fd38d38cbcf738c9b3f2c4b0ac5a907eeb12"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/W-Mai/mirui/releases/download/v0.66.0/mircc-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5f5c2cbbd819abd917566bd7f0fe2831b0a27458998db9022840c154768b6a44"
    end
    if Hardware::CPU.intel?
      url "https://github.com/W-Mai/mirui/releases/download/v0.66.0/mircc-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "780505ec0e2450d15bfda867366bcb40bb00bc25085ffd0badbc7d821065b063"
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
