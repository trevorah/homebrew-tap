class Pupdate < Formula
  desc "Update cores and firmware for the Analogue Pocket"
  homepage "https://github.com/mattpannella/pupdate"
  url "https://github.com/mattpannella/pupdate/releases/download/5.10.0/pupdate_mac.zip"
  sha256 "ffe6bcab8b43f67269aeeeb1f169394a11e39a7ef538b351f652e4d570b3e78b"
  license "MIT"

  depends_on :macos

  def install
    bin.install "pupdate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pupdate --version", 1)
  end
end
