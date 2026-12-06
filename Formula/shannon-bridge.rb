class ShannonBridge < Formula
  desc "Lets the Shannon Android app reach cmux on your Mac over Tailscale"
  homepage "https://github.com/DanielFerrariR/shannon"
  url "https://github.com/DanielFerrariR/shannon/archive/refs/tags/v1.0.20.tar.gz"
  sha256 "b65c5c41165d6fbf42cd0292a759244651532c5f1c317f1067ce7f1e86a1232b"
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
