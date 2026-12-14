class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.304/baton-aarch64-apple-darwin.tar.gz"
      sha256 "721a2fecf4fc634c2864c985b88146532ae703c579cfeacb3de776a15978ee0f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.304/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5d58297fa16e21c5c7eea168513cadd50022086cd8b8156116a60ce9b941b881"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.304/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4249b581f881a4fa415b4af7a6c8af1ca11dee1bab17174f46e90ba43756e002"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.304/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19aaa3c99cba0898cb94c2946e18a012541a84ee556197149533d9e4cb98b0a9"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
