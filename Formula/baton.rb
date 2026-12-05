class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.38/baton-aarch64-apple-darwin.tar.gz"
      sha256 "03d0f46ee60730789e6bb6f9a66d0541cffb22fc56067f4d0f8b0790c0e17249"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.38/baton-x86_64-apple-darwin.tar.gz"
      sha256 "9daeb57372ac73facf8d933fadc79f0ea405c57581ec72e56d236ae348855637"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.38/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "89472ee40693b4b6187a08d37438bb71f3b4e8cc4ba1df3f4ec332d032e95e74"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.38/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9087ccd40faa47280fe328b41641f446672602f08ba032f9b104c37448792aa0"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
