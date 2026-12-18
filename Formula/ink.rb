class Ink < Formula
  desc "A terminal markdown reader that actually looks good"
  homepage "https://github.com/borghei/ink"
  version "0.17.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/borghei/ink/releases/download/v0.17.1/ink-macos-arm64"
      sha256 "6fe0393ffa49216baf243b65b6013a2eb627f0c591e2fbbe74e073f8b06bd010"

      def install
        bin.install "ink-macos-arm64" => "ink"
      end
    else
      url "https://github.com/borghei/ink/releases/download/v0.17.1/ink-macos-amd64"
      sha256 "2f862c5a792e6bddee3bcb8f5ca4c6a5a3d5622a17edb9448c8f6ca17ccfd655"

      def install
        bin.install "ink-macos-amd64" => "ink"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/borghei/ink/releases/download/v0.17.1/ink-linux-arm64"
      sha256 "ec51bc8a2a341557a8b7187a508187f9491b1108e5f166cd5ce5448497097c2e"

      def install
        bin.install "ink-linux-arm64" => "ink"
      end
    else
      url "https://github.com/borghei/ink/releases/download/v0.17.1/ink-linux-amd64"
      sha256 "f24749991dec0a945a8ca45611a0e7b32efa832a24abb9e67f5c779fb1ba541d"

      def install
        bin.install "ink-linux-amd64" => "ink"
      end
    end
  end

  test do
    assert_match "ink", shell_output("#{bin}/ink --version")
  end
end
