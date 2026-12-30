class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.414/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d871ec02fb389a8a6246752cadb5e0ba60745371050a576d31bacd5c6725a8ce"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.414/baton-x86_64-apple-darwin.tar.gz"
      sha256 "fe857a44a3467ba6ddbb6fc151d5a094d136b00a6d6d019948abf24de4b12789"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.414/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed34b7d7820a1d55fefddd8f760565b26174d9f00743c22c6a797938fa258791"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.414/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf9131862edf19a374fee8a2635919a2345f722a2e07f9509583e964f7c28424"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
