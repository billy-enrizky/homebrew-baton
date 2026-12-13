class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.256/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3af5bf9550ddd24fb8c57da295e412940f1768fa2afb7c21a16d7384bc8dab73"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.256/baton-x86_64-apple-darwin.tar.gz"
      sha256 "002ccaa8f04daa347976ffe52ca3331cfa54c5ff5cd8bbaaf426c9fffccf7b5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.256/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "136ef46dc8d6c013e2ab2f4bbb13120ad12547e186049c191ef983b808405de9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.256/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07067e83ce76b6910f373121e50835d889dec67e9f503a6d19307e8b68bee52b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
