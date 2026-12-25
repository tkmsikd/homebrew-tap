class DltTui < Formula
  desc "Fast, keyboard-centric TUI viewer for Automotive DLT files"
  homepage "https://github.com/tkmsikd/dlt-tui"
  version "1.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tkmsikd/dlt-tui/releases/download/v1.4.0/dlt-tui-aarch64-apple-darwin.tar.gz"
      sha256 "c23f85e3df754b93459ce9f4fa799114648a37dd8cd8bb2e872d96480277102d"
    else
      url "https://github.com/tkmsikd/dlt-tui/releases/download/v1.4.0/dlt-tui-x86_64-apple-darwin.tar.gz"
      sha256 "9576fe4720b5959000bd855f52b23a0b246b4f92298bda67c6d65b35cce7e4e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tkmsikd/dlt-tui/releases/download/v1.4.0/dlt-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c3e9db1726735262b5b85e0be0ea48c8f28f9ec0aeec595b6c4243c82106f5d5"
    else
      url "https://github.com/tkmsikd/dlt-tui/releases/download/v1.4.0/dlt-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5daa9396a31d1970a08c5f01c8f6fdfdb4399a5999d0985e908302b3cffa15d1"
    end
  end

  def install
    bin.install "dlt-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dlt-tui --version")
  end
end
