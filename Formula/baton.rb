class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.13/baton-aarch64-apple-darwin.tar.gz"
      sha256 "04983df93dc81f5920cf050b50b915ca6d0200443f8c94a7451fdf3604f30923"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.13/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7aed3a42415953bc777b173193c07362824f1c41582ea413bccd75411b31551f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.13/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "09e6014bd51c14eb9e9c19221d4da63ae11a1647fc58b728d1be628aac8f4c38"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.13/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "91c6993df4a990b7c8f35c8da52cc31bb64a6c37c837e813de5b598079cbbabd"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
