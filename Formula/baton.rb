class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.296/baton-aarch64-apple-darwin.tar.gz"
      sha256 "17ff9b66e9226894e78e6a1806603acced92ef815e71d803d7ea690ff297b08f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.296/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ba94258cb62a18340f7bd66be5981bb24fe3339442db59dff7fd48e00896cf69"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.296/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a4fe3e6d73e9611dbc5c80c985374545570cec50d1d28f4f8ad2f7f342128d3"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.296/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "471e17bac92338d33375919923e9bfb9bab13680294735e6d380fa209c5b09c6"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
