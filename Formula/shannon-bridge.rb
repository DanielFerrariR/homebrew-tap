class ShannonBridge < Formula
  desc "Lets the Shannon Android app reach cmux on your Mac over Tailscale"
  homepage "https://github.com/DanielFerrariR/shannon"
  url "https://github.com/DanielFerrariR/shannon/archive/refs/tags/v1.0.14.tar.gz"
  sha256 "128768b206ebd57689f94c801f8703f794008fe14def819c1b0ee1898c4ec2c5"
  license "MIT"

  depends_on :macos
  depends_on "node"
  depends_on "qrencode"

  def install
    libexec.install "bridge/shannon-bridge", "bridge/cmux-bridge.mjs",
                    "bridge/phone-browser.mjs", "bridge/cmux_json.py"
    bin.write_exec_script libexec/"shannon-bridge"
  end

  def caveats
    <<~EOS
      To start the bridge and pair your phone, run:
        shannon-bridge setup
      It installs a background service and shows a QR code to scan in Shannon.

      After `brew upgrade shannon-bridge`, run `shannon-bridge restart`.
    EOS
  end

  test do
    assert_match "shannon-bridge setup", shell_output("#{bin}/shannon-bridge help")
  end
end
