class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.271/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3f28b290d25789811470200797f327b4d6bb6aa06df795b9b83763d72422aa4a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.271/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ff6f36fcd4937f74b514583a6e97f333aafadac58b3cf97a26f364fa54489b6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.271/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92f831e96935b84b4afaca4a9949024fedf9f5838052a0e414996acf149eaa39"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.271/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ce0e95617ac41012394911298c4451860c70ffe286011eed88b36d8117cc6b2"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
