class Why < Formula
  desc "Show where a command on your system really comes from"
  homepage "https://github.com/akriaueno/why-cli"
  url "https://github.com/akriaueno/why-cli/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "b07aa676220ae6e943e2343f2b04b62a8c8f81707dc8832c39c0a9d3edd1a347"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", *std_cargo_args
  end

  test do
    system "#{bin}/why", "--help"
  end
end
