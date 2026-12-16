class Graft < Formula
  desc "Copy-on-write workspaces for parallel coding agents"
  homepage "https://github.com/404khai/graft"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/404khai/graft/releases/download/v0.4.0/graft-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "41c547d35c6abdc44ce27917c5c7f8a2974f46a781d3c88225b5bd6ab19b45cb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/404khai/graft/releases/download/v0.4.0/graft-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d4a9642a4769ffc5a1ad4cdb40e1f26a1f4233010249b7bd16b15d288f3f6d85"
    end
    on_arm do
      url "https://github.com/404khai/graft/releases/download/v0.4.0/graft-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe62e11c9c07a29396a4608f6964b7b5885523d369de50ce2895b2ed5bdb8f57"
    end
  end

  def install
    bin.install "graft", "graftd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/graft --version")
  end
end
