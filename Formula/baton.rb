class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.321/baton-aarch64-apple-darwin.tar.gz"
      sha256 "327d33555777de67dd0b00e179ffbd2acff7302321140f99e706acfe8cc1be92"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.321/baton-x86_64-apple-darwin.tar.gz"
      sha256 "30a5c5ce612ccb8adcac6dab516f011aa3eec52a4fe42c4d809ddcfd1507b229"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.321/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bba6169dabdd8e50854583db986780e0e6585d109ad047dc12bcbd191cb84d15"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.321/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff847ff30e5a8136b6b9287089305c28a3748bae9b9e5499db02726ec885e73a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
