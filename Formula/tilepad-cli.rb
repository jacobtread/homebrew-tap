class TilepadCli < Formula
  desc "CLI for developing tilepad plugins"
  homepage "https://tilepad.pages.dev"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/TilePad/tilepad-cli/releases/download/0.7.0/tilepad-cli-aarch64-apple-darwin.tar.xz"
      sha256 "7cba5b9d857fa727a14416138abecc80ef4d785e99dc07a2e759941c974f198f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/TilePad/tilepad-cli/releases/download/0.7.0/tilepad-cli-x86_64-apple-darwin.tar.xz"
      sha256 "1b83bdeef2393a4f641ad566e7c02ef3c672f1c9a37775dac7ee3e8c5fe2a9a5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/TilePad/tilepad-cli/releases/download/0.7.0/tilepad-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0529efe403812c0e5b583bdf3cc43491775a866bc0b4232dfd0777ead6909f74"
    end
    if Hardware::CPU.intel?
      url "https://github.com/TilePad/tilepad-cli/releases/download/0.7.0/tilepad-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f5e90620e1db4e69ef43ca8df7ad430ebba50211945ce09c5768e294d1996038"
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
