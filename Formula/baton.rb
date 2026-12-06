class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.73/baton-aarch64-apple-darwin.tar.gz"
      sha256 "4ab385a7ea05d1731721ba36f8f5c71440d68cd4e1b6f5528d552f169d786ed3"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.73/baton-x86_64-apple-darwin.tar.gz"
      sha256 "15a93bbbd8a325fd6de7150a2b7517b0aa9efd66f2975ee0ffaa8ac71652cfbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.73/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "852338ee57524a7d62bb0e4d522dd1be751f6961a8dba1d7e6c573358a816299"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.73/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8dc6375f2d986078eef0ffcffe53d07b41237612dc012c034e05749a26df49a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
