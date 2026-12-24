class Asm198x < Formula
  desc "Assemblers and disassemblers for retro CPUs in a single binary"
  homepage "https://asm198x.github.io"
  version "0.0.114"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/asm198x/asm198x/releases/download/asm198x-v0.0.114/asm198x-aarch64-apple-darwin.tar.xz"
    sha256 "67b96a15dca4b28ece7dd1555f9f25d36bd263be7eb89c60fa52904e29cc9e88"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/asm198x/asm198x/releases/download/asm198x-v0.0.114/asm198x-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "00c1b7f15f2c1cc9fe16f0c859daac056f0b0d099d3c8758999ae5c5ccfe4cdd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/asm198x/asm198x/releases/download/asm198x-v0.0.114/asm198x-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c4e4b0f20dec111d2d3ca481f5945a34dd97f6a7fa2ae51122d210e57d8bb650"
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
