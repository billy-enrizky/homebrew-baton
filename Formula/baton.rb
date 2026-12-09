class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.153/baton-aarch64-apple-darwin.tar.gz"
      sha256 "8d85e3f00a92337aefface97ef98ae3abbe7de5cd0167153d089621e1d8a4f5b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.153/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d29b3f3ece5d29e6063cc486d056ce3a8d999cbf230a735adc0eb8c05a967702"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.153/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ce72ff831391d7e34f37a2afb69c40aedf3f2ef7928cb722144dc4c8754507c8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.153/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb37046afa67991a064a32f64ec7c58d6d2b407ba9894ee9144e2e1a10a1d2ea"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
