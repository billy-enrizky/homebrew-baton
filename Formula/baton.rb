class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.118/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7c0e5df7f20acdca7697f484e402188be7c24d2f1b36c25a35408b33d396c605"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.118/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1494276c32ca55924bc4fd1f9d3ea252f8033e9ea3d889e3cb223a889ec460cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.118/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9374fd92258c0e38073f1bc45d9068f839d7ff3e4b14637905f1c8039333b387"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.118/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "469c58937350a53726fd6e29e5888caab8fa0e73a734ec8612721f26cc806b7e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
