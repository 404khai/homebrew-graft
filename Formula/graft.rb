class Graft < Formula
  desc "Copy-on-write workspaces for parallel coding agents"
  homepage "https://github.com/404khai/graft"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/404khai/graft/releases/download/v0.2.1/graft-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "ed0db2a695bbd084cfeee9a6ba27e612a30a2339edeaf4f3b8a89e4ae6774c9d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/404khai/graft/releases/download/v0.2.1/graft-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b7b77e3a675911eda40ad100921e3ad5d463bf5d6e6be2f8727b22b6bc34af3e"
    end
    on_arm do
      url "https://github.com/404khai/graft/releases/download/v0.2.1/graft-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fed755ce65ac47cadab0f2ea895d280cf934a8e0c782546e17b504a67fb6a701"
    end
  end

  def install
    bin.install "graft", "graftd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/graft --version")
  end
end
