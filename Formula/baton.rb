class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.348/baton-aarch64-apple-darwin.tar.gz"
      sha256 "24fec4db0b2f9ca2d27b17eb4f858770f499cba73cdec00ecadb40d604f9a224"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.348/baton-x86_64-apple-darwin.tar.gz"
      sha256 "71d973dd173daeec57f1ebb7e442d326eca9c619947f020ba9b95ce1685e99ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.348/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8aa7753fb5d531b42d41cdbc6ce8db9fa66d6b4da886c9452225c42634b7b5bc"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.348/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4627ffc6dcc72954a60c97e045d53f74a1e299100aa03ead83af78404d53ae92"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
