class Why < Formula
  desc "Show where a command on your system really comes from"
  homepage "https://github.com/akriaueno/why-cli"
  url "https://github.com/akriaueno/why-cli/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "b2e400a1b4dfd746046f459030ebca6eb35dbd5960afc899ba5540e26af0687a"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", *std_cargo_args
  end

  test do
    system "#{bin}/why", "--help"
  end
end
