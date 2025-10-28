class Ccsync < Formula
  desc "Sync Claude Code agents, skills, and commands between global and project configs"
  homepage "https://github.com/onsails/ccsync"
  url "https://github.com/onsails/ccsync/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "af25b3705322c4689b476b2cc46b9d50e7b02e9f1c96a1d8706ae360e8cae2bb"
  license "MIT"
  head "https://github.com/onsails/ccsync.git", branch: "master"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/ccsync")
  end

  test do
    assert_match "ccsync", shell_output("#{bin}/ccsync --version")
    assert_match "Claude Configuration Synchronization", shell_output("#{bin}/ccsync --help")
  end
end
