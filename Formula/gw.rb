class Gw < Formula
  desc "Git worktree manager"
  homepage "https://github.com/akrivka/gw"
  url "https://github.com/akrivka/gw/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "05610630d4a9c2b1fcc972684ed940a85607aeb632785cb27f6bd1d9548f7642"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match "Interactive git worktree manager", shell_output("#{bin}/gw --help")
  end
end
