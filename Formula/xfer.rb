class Xfer < Formula
  desc "Secure file and directory transfer over a direct TCP connection"
  homepage "https://github.com/cdenihan/XFER"
  url "https://github.com/cdenihan/XFER/releases/download/v2.0.2/VERSION"
  sha256 "b4b16faea52dc04ccfe32f7b342094855923ebf599a3cac1940470a2d6d7c261"

  depends_on :macos

  resource "binary" do
    on_arm do
      url "https://github.com/cdenihan/XFER/releases/download/v2.0.2/xfer-2.0.2-aarch64-macos.tar.gz"
      sha256 "b328d40800f9b09a784c3397d20733fc38ea19ea16520f04aa1aea938345fe96"
    end

    on_intel do
      url "https://github.com/cdenihan/XFER/releases/download/v2.0.2/xfer-2.0.2-x86_64-macos.tar.gz"
      sha256 "95058a91b25384aa751f8a5a36b27860ba877559f9ffcf24ab2a95053655cb7d"
    end
  end

  def install
    resource("binary").stage do
      binary = Dir["xfer", "xfer-macos-*"].fetch(0)
      chmod 0755, binary
      bin.install binary => "xfer"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfer --version")
  end
end
