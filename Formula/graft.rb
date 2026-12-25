class Graft < Formula
  desc "Copy-on-write workspaces for parallel coding agents"
  homepage "https://github.com/404khai/graft"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/404khai/graft/releases/download/v0.5.0/graft-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "8005d091e13ca3d6b702b53c8f736c03563561fadacdfc18ad634b9f8fa98289"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/404khai/graft/releases/download/v0.5.0/graft-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "518d476a2b43fc69b01963d2d9d22af2792938a4feb44e9575cee6cec727d8f3"
    end
    on_arm do
      url "https://github.com/404khai/graft/releases/download/v0.5.0/graft-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac717d88c66d7800616c4ab843c86b059373058f6746d7ac2afb2d0939e825f4"
    end
  end

  def install
    bin.install "graft", "graftd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/graft --version")
  end
end
