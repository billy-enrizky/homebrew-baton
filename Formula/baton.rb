class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.23/baton-aarch64-apple-darwin.tar.gz"
      sha256 "4e70cdb4f855d08ba92e09303aedd8b3882010803057aaf1af2f23ea192e37b7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.23/baton-x86_64-apple-darwin.tar.gz"
      sha256 "dab411785d8b7229bd0812f446a288421a15d45f6d7239ca5b2d7d621fdb14a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.23/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d32410f0f0702b615762176712350ae120c764291a28d0591e00bb4d3023b220"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.23/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "439fa4fc538b0c54f9b0b714e5a422fdcf83b38f8f5efa02e9e2a299cb7398f1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
