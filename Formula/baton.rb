class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.112/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a3dc34499ac2f66cb1b50654f3458a4ce5e3313b09e650ba247fdf3c69372c42"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.112/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5efcae0e705bb7f4db72a1fc1686b9709d50091e52e1d738c6292a46d42b540a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.112/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b856f3177911d4d488d0c4abbf72e57fca1965d4234b8df21661fa61b62b7f75"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.112/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4fe15b39ebfe7180bf3fd7039dad3f581223687176cc5a7418e7e3a8919c2e6"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
