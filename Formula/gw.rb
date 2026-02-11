class Gw < Formula
  desc "Git worktree manager"
  homepage "https://github.com/akrivka/gw"
  url "https://github.com/akrivka/gw/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f1f22c5d392fcd2ed020d18de7b8ee7f2b9d66bbd386ee07a5afb927c45debae"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match "Git worktree manager", shell_output("#{bin}/gw --help")
  end
end
