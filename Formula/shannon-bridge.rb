class ShannonBridge < Formula
  desc "Lets the Shannon Android app reach cmux on your Mac over Tailscale"
  homepage "https://github.com/DanielFerrariR/shannon"
  url "https://github.com/DanielFerrariR/shannon/archive/refs/tags/v1.0.40.tar.gz"
  sha256 "534c1f3be4dfa4e0efccb87dd5d43e64e03d35fc8ad4d68fbd41919c62f62dc9"
  license "MIT"

  depends_on :macos
  depends_on "node"
  depends_on "qrencode"

  def install
    # Every bridge module, so a new one can't be left out; not the tests.
    libexec.install "bridge/shannon-bridge", "bridge/cmux_json.py",
                    *Dir["bridge/*.mjs"].reject { |f| f.end_with?(".test.mjs") }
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
