class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.27/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f3103b4fa265bbe4f76a9b8d141541e72609371ecf98e775137837ceb67bbf89"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.27/baton-x86_64-apple-darwin.tar.gz"
      sha256 "74cfbef7fe23f7c93fe8d5b95d3800196f4f3efe1a20babd0e1ba246c5e2388e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.27/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "174cb7fd3ac56b2feab8d44ef49c78e92ee67564fa6cc7863aee30c2afe5cc4e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.27/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "180c7cbbc8eafe28af63b03adc3ddef4b0c6dc5e2aa41d1ae7e28169692b9b21"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
