class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.115/baton-aarch64-apple-darwin.tar.gz"
      sha256 "545604b6b79add34634ef53a51bc2e0f3a0ce14b587a621a1f3ffc131b3855d7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.115/baton-x86_64-apple-darwin.tar.gz"
      sha256 "fd78caaafbeaa83c81fe29680b19eea460f44902b28ff68a309eb3925e955553"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.115/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c7199719b6366dea268b8d645cfb73b06d2bf27f742d96ff944ff521a76e2a3f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.115/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e26b63a2d8fb2e2ec71898a689c332d91030ade170f603dc4db075a21fc6e99e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
