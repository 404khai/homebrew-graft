class Graft < Formula
  desc "Copy-on-write workspaces for parallel coding agents"
  homepage "https://github.com/404khai/graft"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/404khai/graft/releases/download/v0.3.0/graft-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "133fc6d6462375ad9a4e44e9c21fc6c5f23ec5ae2fc3b404ea718da39f7c5116"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/404khai/graft/releases/download/v0.3.0/graft-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f5d4c726de975797b7b77f7c5d847a3d18481f0fab483f7037d1b40ff6521d6"
    end
    on_arm do
      url "https://github.com/404khai/graft/releases/download/v0.3.0/graft-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "71cc50539c9a2e3e2f8004a4f85a05ba8617fd4b1f918fdb103c5a388960f556"
    end
  end

  def install
    bin.install "graft", "graftd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/graft --version")
  end
end
