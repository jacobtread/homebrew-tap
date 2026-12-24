class TilepadCli < Formula
  desc "CLI for developing tilepad plugins"
  homepage "https://tilepad.pages.dev"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/TilePad/tilepad-cli/releases/download/0.7.0/tilepad-cli-aarch64-apple-darwin.tar.xz"
      sha256 "ef6c902139d87ddb2ad65712f2eb7614b8148d14146d5a6c468494009fcc28b2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/TilePad/tilepad-cli/releases/download/0.7.0/tilepad-cli-x86_64-apple-darwin.tar.xz"
      sha256 "15e06ebe7c16f3a4400646a01c7a1c477c3bc4dec68ac11c57eefd47bdf8db3f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/TilePad/tilepad-cli/releases/download/0.7.0/tilepad-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5da8df737bda113da59f6df4e153df13c817517c28a35340bc5a386e3b1eb86b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/TilePad/tilepad-cli/releases/download/0.7.0/tilepad-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9636c5d4d87017a505d1dac8bcadd1a18e96cdbed9bb1a3bbee24c3231434c06"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-pc-windows-gnu":            {},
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
    if OS.mac? && Hardware::CPU.arm?
      bin.install "tilepad"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "tilepad"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "tilepad"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "tilepad"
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
