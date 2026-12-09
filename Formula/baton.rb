class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.158/baton-aarch64-apple-darwin.tar.gz"
      sha256 "77ae79f7862d57dd4383069c0d5d8a59e13781d8b82abc75a2ce98fb1271e1ae"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.158/baton-x86_64-apple-darwin.tar.gz"
      sha256 "809ce75eb7bd9d030a489244ab00309619f8ab6438ccacaa643ecd76c63cbd64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.158/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0b806dfd6f026c1ba09f40792cd76585a367e1d89c71023c41efbda96dca86a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.158/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc4b9ad304d20ee8c0d131bee449bc061d627f4efd57908519566a9d162c12c7"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
