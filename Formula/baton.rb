class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.7/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a7ecc67cfb01e1619f38fba2dcb76dc0f66f961bc5cd03c59d0e9ac778df8530"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.7/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d5a4e68efe6839b0b56ca002b52c1f72b03cfde7503527831277ab0b8f40a017"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.7/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cab46610123d280f25ad676bf709447ea0502d049c999a68154c365f06fec016"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.7/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe8b326c2848e1895c14bd1d6dedcadb368f2fe132c28018de8a5420fda5b775"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
