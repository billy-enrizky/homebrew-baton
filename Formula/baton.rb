class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.175/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f258b60ee1f5b81a73a60de9a05ca1f835d79fa5e25b2c1cd72b17cfaeaf0867"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.175/baton-x86_64-apple-darwin.tar.gz"
      sha256 "81050e0adc0265b82eb6ac805ebb0246d56165d4ef8c33391dd99bf65153f654"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.175/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "96735c09d8f9b8781d8feb1f00feb873848905c03bfcd20dd34281217720d160"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.175/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c7bcbae83615ddad5337efb7b21f4bafc99fe1e2c58c77e2e2ff8278bb461f6"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
