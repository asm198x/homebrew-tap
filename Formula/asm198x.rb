class Asm198x < Formula
  desc "Assemblers and disassemblers for retro CPUs in a single binary"
  homepage "https://asm198x.github.io"
  version "0.0.107"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/asm198x/asm198x/releases/download/asm198x-v0.0.107/asm198x-aarch64-apple-darwin.tar.xz"
    sha256 "965eb7f25104c506d6c45da1623544b8502db42dee3b4b3c73b77bb7c44d55b5"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/asm198x/asm198x/releases/download/asm198x-v0.0.107/asm198x-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5c7bb97c0f3199474e6397ea92e43d8b6fe5ccc5fa04a334cd405c643abc429b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/asm198x/asm198x/releases/download/asm198x-v0.0.107/asm198x-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "66fd396710b3ab2854e0e228e6d131184b89e62a278a947bcb4569cc4f1f3c74"
    end
  end
  license "GPL-2.0-or-later"
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/asm198x/asm198x/releases/download/asm198x-v0.0.106/asm198x-x86_64-apple-darwin.tar.xz"
    disable! date: "2026-12-24", because: "no longer supports Intel Macs. The last version that does is 0.0.106: https://github.com/asm198x/asm198x/releases/tag/asm198x-v0.0.106"
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "asm198x"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "asm198x"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "asm198x"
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
