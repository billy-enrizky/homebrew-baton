class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.97/baton-aarch64-apple-darwin.tar.gz"
      sha256 "84171797448e6bd6294aa848c70302442d7c9cea3239a06e9323923fcbf4c896"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.97/baton-x86_64-apple-darwin.tar.gz"
      sha256 "38971bc1d27efea0a3fef27784faea3d4c9778f918f3dc1ee8bb24c03f48626f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.97/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23a4247d05e510f1b5d529e190fbe6af567afb1dfd8a159479e09cbe0fadc1d0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.97/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3385f2cd80ec5483557a9a06e6301c3770e8fdbf0ebf1135f1c65f6453dc51d1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
