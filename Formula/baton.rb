class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.72/baton-aarch64-apple-darwin.tar.gz"
      sha256 "013151117f4be427e0832320e8da0c4de01f716dfc13431d37a44c93ed362bba"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.72/baton-x86_64-apple-darwin.tar.gz"
      sha256 "b7b8228b6a5548455cfd32f56235f6001275d72bd0522337aaaa55ff6fbd3334"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.72/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "40128338c0cd23c2b4e82a357df0fac35a1e2f8df75c42ebdd15ecf9944a0113"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.72/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "32124ca9593bf9914f6725e5e34c0d592a66a8101a9884128f07e4b8636dfd69"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
