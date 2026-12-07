class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.96/baton-aarch64-apple-darwin.tar.gz"
      sha256 "05dac9c1ebd1d52d2b4419b288e8cf13946cb213d01d76439f8d690e4b3e6f75"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.96/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d79c31b72dcee24c236df3f10967041aa0cdc41922cb4e312131c4e7687f33b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.96/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b13d44b9563a2155778bbdd7878803f1732d768b5d930a78b2a4b167e31f44eb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.96/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e2616295f30283440accd89b3834113cf601f91a751cf7ab036535120dfc1cd"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
