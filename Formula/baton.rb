class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.319/baton-aarch64-apple-darwin.tar.gz"
      sha256 "59df43dac706c371378d186e1f87a014c31e865447ef16ce216aed82a1a66da4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.319/baton-x86_64-apple-darwin.tar.gz"
      sha256 "15c403b9855618719324cd144062c77e432f6417c260f83583e2977a4505a179"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.319/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "41076a8423020e4737ba7addb86436287f839f7ae902edfb406c2d3cf97393b6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.319/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b03404a7f1a63d02c50d67b45b04480ca330d7d375b8372e315c7e3d313c3b0"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
