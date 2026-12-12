class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.216/baton-aarch64-apple-darwin.tar.gz"
      sha256 "160296f83decb4a486121932ec56ac24a63c283367be0c1266fcb36aca98e46f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.216/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c6036c9b9a0ceddb9018ff1c6c9d199e2686aa6cfd0b8920eb794b4f1bc28fe0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.216/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90b0d5a9db335fbab2b11309f74b8235921f198d122f255a4022572b06d9f1f5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.216/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "096be27e4aace9995c415541df0b91fde8f84a481452b92447e57d602fe647e5"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
