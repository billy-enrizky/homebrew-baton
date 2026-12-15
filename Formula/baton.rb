class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.330/baton-aarch64-apple-darwin.tar.gz"
      sha256 "5a411d17a3ce718c63180a4213841cfc784531ef8f001ecacdf8cd7fcdd41363"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.330/baton-x86_64-apple-darwin.tar.gz"
      sha256 "edd791d6ca8d5b7099587cdb1a606a1d99ee5caaa4571c7cb077d74447a97749"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.330/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "66af75eeb417c8bbfef6c981cc8907653efc143085a15cca11bcbd92487aa7ea"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.330/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b86c0480a22fb6767cc651deb2080e7d1fd290c7005f06ea992828410e314ea1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
