class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.387/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0620ebd04b845eb8717ca77191c8093486e007e87bb1ddc845eac6ee774e7059"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.387/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7bfd3d5bd461fb6ee335e853834d6233f734e2ae8948758fb1482172da7ed05a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.387/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "39c8e97236647a7dc63608e983f144ce324c0bc1c57eeb2d64c5fc96092227b0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.387/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1e07f13ce04b2c394d169283d114581350bd1c3595c4fe394e58675938c7344f"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
