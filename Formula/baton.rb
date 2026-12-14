class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.302/baton-aarch64-apple-darwin.tar.gz"
      sha256 "aeba8b1c73ed2965e5198da511f20d84697e31cc4811fec293688152055f7444"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.302/baton-x86_64-apple-darwin.tar.gz"
      sha256 "125c5a8234d5398f6a2e6521bb9d21f8e627eda3b7b8c8bced0933564e2e857c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.302/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ba3d68764c6495f976dc8fe3a4dbfe0f8e7fa54a1442c966814343f7abc48d7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.302/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bda3333b2fcc69190d055f42c328e14b8e92eecf8d5c1a4aeeee3ca78a4de9b6"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
