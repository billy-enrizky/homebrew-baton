class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.60/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ef8b0bc2c7a8d8aebc6d40691fd43564697ba102d3fb0890347aa58d86158307"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.60/baton-x86_64-apple-darwin.tar.gz"
      sha256 "64ebd292209b66fc953a011c25db4c0db0285b0e9bf96ce44acaefe1d56af8a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.60/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1496f2bcc18d85a116b768f4d2da93fe3dd94e7bc198883c12d077f3a8022048"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.60/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "025139ba8cd5f6f2e5380b6a3153ead7a1eb9f48815fd81162c6f496a71cd7ed"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
