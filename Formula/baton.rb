class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.260/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c7e3ca3e3fdf777d0fda30e879e6684c2ec6b13c540c434b15943cd4b37b8bf2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.260/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f29f380471f492cf2f4d5820bbf536428641d53c559a23a438a3dc3fe2f1d522"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.260/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "84ad69b6897f8ef38fe2cc800cc460b9314bf540838732764f802a6cd4ead96e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.260/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44f38113f1924426f03c1df89aef676b3eb2b8eef9164f4e1c0e403d5efd788c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
