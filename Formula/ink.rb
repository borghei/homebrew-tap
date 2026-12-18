class Ink < Formula
  desc "A terminal markdown reader that actually looks good"
  homepage "https://github.com/borghei/ink"
  version "0.17.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/borghei/ink/releases/download/v0.17.0/ink-macos-arm64"
      sha256 "58206c892c813b6e3c35ca23f6b8e7673570f3a71008206bfad5d8dc2f050083"

      def install
        bin.install "ink-macos-arm64" => "ink"
      end
    else
      url "https://github.com/borghei/ink/releases/download/v0.17.0/ink-macos-amd64"
      sha256 "3b8de7606d291e904a926f9beba9b0ae8f8b4872fa34d09f9539eaa1e8cd1357"

      def install
        bin.install "ink-macos-amd64" => "ink"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/borghei/ink/releases/download/v0.17.0/ink-linux-arm64"
      sha256 "21c9d87f47df59f4f99ea24018dbdc9af8655ec78a9c9ba081e31e3917464efc"

      def install
        bin.install "ink-linux-arm64" => "ink"
      end
    else
      url "https://github.com/borghei/ink/releases/download/v0.17.0/ink-linux-amd64"
      sha256 "241f6dbae6f9fcc940b22c6154dce632ee5e9aa0ffb243de0ca690356e7c15a5"

      def install
        bin.install "ink-linux-amd64" => "ink"
      end
    end
  end

  test do
    assert_match "ink", shell_output("#{bin}/ink --version")
  end
end
