class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.165/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1ab4ffb2d3f93f3fd9854a6a0bf37dfb71a7f736ba10d56219f97bc8044aa337"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.165/baton-x86_64-apple-darwin.tar.gz"
      sha256 "81127b7e5c69e486dc060ee839dd8ed9cc48a3f87753c78613faf7f47238a38d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.165/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee60611a6eba146408b1cdd43b4cdd8a673bab8451a554575d20bd3554e4e062"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.165/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b9e8b359c7b790ee26cb48d8ca1216216758580bb9fa0f4809b4e8e97f4970c4"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
