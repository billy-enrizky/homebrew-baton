class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.219/baton-aarch64-apple-darwin.tar.gz"
      sha256 "df6d37b8a65a11117c75fb8e980ee6ca2fdf70bdc75fd863b242761dc66108ed"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.219/baton-x86_64-apple-darwin.tar.gz"
      sha256 "73fe1b614b4d80fd2b2bda5c8cff77658fc297a7becbd47b252fdcec99f57d6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.219/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "148b42d80832f1325aea261d69f532da58a6927dba5b1c357ea37f4b2e32eaa2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.219/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3cfcba8256b73c66745f34c0e3405e7554af96debed62d3dd8e8c0d9209d9d1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
