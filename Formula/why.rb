class Why < Formula
  desc "Show where a command on your system really comes from"
  homepage "https://github.com/akriaueno/why-cli"
  url "https://github.com/akriaueno/why-cli/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "bd3de6b069bf4174c444e435ee8b6333f7f2bb3ef7ed5c34f2c22fd2a69bda75"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", *std_cargo_args
  end

  test do
    system "#{bin}/why", "--help"
  end
end
