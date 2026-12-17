class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.350/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c58ce738141645d4c16a9056046b0bb7efb41dd96abae6f0226501556a392b12"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.350/baton-x86_64-apple-darwin.tar.gz"
      sha256 "31a803626d92125a6bec0b642464df454582454d807d40733a38c749f7899efc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.350/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf8cb3e8a00ade1cc79f56620a615fb692ab0c89fa995c6a6a868b21852c7ba2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.350/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6dc6d8f9d7009fab26aefb669469a7602147cb9e3ea7d89e657d243f99a1e83"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
