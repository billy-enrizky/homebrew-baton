class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.41/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c86778d8687b10a4674eb5248f8f321887890a0171697e483d2feaa32e5c3fc1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.41/baton-x86_64-apple-darwin.tar.gz"
      sha256 "6f6a13a413a7cdd8761334fe96162e175a3f6d4c32d0d09da4cffefa8c7cc30e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.41/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "db04b173abb40356b127edc687ad18deb8468d73060fefdad0045b53fd403448"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.41/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb269c3def5bfc8aa17b7a24e6edf4f64b177527cb4ed8427848b9ab2082c7eb"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
