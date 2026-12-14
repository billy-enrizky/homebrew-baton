class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.287/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f92b1290f81864b78ed9519e1be10eb8e4d340d5c144a74159156a16c62610f7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.287/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7ec06a20b4a20bece8ea6dc601054aa0d628ace46b9f9b9ffd359fab59bb1d28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.287/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ea22a5bf9b569acfa59430924dbb8983b7f67854010106bfc05ced775e4204b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.287/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "43d0b20b268c72100f08f8b2be1b97468098b823c9bf86426c1f5f0a1c11c6c3"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
