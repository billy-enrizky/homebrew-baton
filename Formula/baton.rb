class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.396/baton-aarch64-apple-darwin.tar.gz"
      sha256 "dade3d7e2de6346c0d0f31a029fa096342b48f8d19f3b792248a3abd291bf2d3"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.396/baton-x86_64-apple-darwin.tar.gz"
      sha256 "436efb2c2f46bc144e7264ec94b9700be64c21f3665092b3ea55851259a01058"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.396/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "16dc9f1203aac2cd2c62c61bdeb2f32a8be7366883b4d8b0dc5d18fa24826516"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.396/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d94d1b31bde79f8ad4c94c44f61d0e1d20e56e4bb1f33112d8feec8b2a24dac"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
