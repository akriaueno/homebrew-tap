class Why < Formula
  desc "Show where a command on your system really comes from"
  homepage "https://github.com/akriaueno/why-cli"
  url "https://github.com/akriaueno/why-cli/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "47f62d1d8c1197373e96d0096a16e76d45709316d438ddbac849ee3c83d7079c"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", *std_cargo_args
    generate_completions_from_executable(bin/"why", "--completion")
  end

  test do
    system "#{bin}/why", "--help"
  end
end
