class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.374/baton-aarch64-apple-darwin.tar.gz"
      sha256 "061266cbdb7f0fe20d3c43938c3ba8f3bee9731e2c6e89634ca883d166cf2752"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.374/baton-x86_64-apple-darwin.tar.gz"
      sha256 "b36e153b197599d6ab701a371fb4ade880aa09dea8df0a7e476acaa1f492f6ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.374/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c78ba1a8b9e7ed0b6a4f5203be0f584527a09f7d938152512e6ee9e018396e6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.374/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b27d6eeaab0f82c09f6aaf9dd53ddc2394ed2f8afdb547127349253d17632c25"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
