class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.293/baton-aarch64-apple-darwin.tar.gz"
      sha256 "b3c2b702885c581d588042421fda23af686c82ffa2566954820cb68edba1384b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.293/baton-x86_64-apple-darwin.tar.gz"
      sha256 "8df12301b96f79f70fce1281c39d0dac2bc6422d726f947c06059c90976f9b28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.293/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ae7be612f2916c094359f27161302687cedff46d37ad17a21924557b9fc4b5b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.293/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2ad704d75d2161d0d0a1a84b05461e15b26447c127675f66af9e2e57d6c3d4bd"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
