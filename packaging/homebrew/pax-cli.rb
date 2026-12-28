class PaxCli < Formula
  desc "Inspect project tooling and delegate to the native tool"
  homepage "https://github.com/rkendel1/pax"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rkendel1/pax/releases/download/v0.5.0/pax-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "a68c64f2ddd60c52863fe505add2538f874da2e243005cf139a5aac546e31831"
    end
    on_intel do
      url "https://github.com/rkendel1/pax/releases/download/v0.5.0/pax-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "177451632853dcc0949bbf011764016236bdb96442e6e5e94b618c10b8096dbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rkendel1/pax/releases/download/v0.5.0/pax-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "64d0b71187a44aacf47af0e982579664fd0712304884568652432aae2dbd9f76"
    end
    on_intel do
      url "https://github.com/rkendel1/pax/releases/download/v0.5.0/pax-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eed010c5b5601defc75c80dcd5e36b06cbbf7a30585cd1a3483c6758a63d3347"
    end
  end

  def install
    bin.install "pax"
  end

  test do
    assert_match "pax #{version}", shell_output("#{bin}/pax --version")
  end
end
