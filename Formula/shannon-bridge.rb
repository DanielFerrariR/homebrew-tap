class ShannonBridge < Formula
  desc "Lets the Shannon Android app reach cmux on your Mac over Tailscale"
  homepage "https://github.com/DanielFerrariR/shannon"
  url "https://github.com/DanielFerrariR/shannon/archive/refs/tags/v1.0.23.tar.gz"
  sha256 "9cc7a95abcf59ac6e4fe54e5788fa7633335f643aa205a1fa7c6c3341de4eef1"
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
