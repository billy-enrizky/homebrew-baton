class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.183/baton-aarch64-apple-darwin.tar.gz"
      sha256 "65bdaf2069f924d42a719e9b45d530e4c4fcbb79b6a31c8f764fb4c1b78ee7e5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.183/baton-x86_64-apple-darwin.tar.gz"
      sha256 "462dfd971e98685688b8c08157169ffb807869cf034dcf1deb6839582c3cfc57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.183/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4277ecdd2f1df369af4d91d1b5dec9ccf936152688760b3c43b874d53fb3069c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.183/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b51c9ce62a5ae36201c2c205b7ca00d6e6aeaef75dd1194553d2b3966b0d3243"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
