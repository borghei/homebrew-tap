class Ink < Formula
  desc "A terminal markdown reader that actually looks good"
  homepage "https://github.com/borghei/ink"
  version "0.16.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/borghei/ink/releases/download/v0.16.0/ink-macos-arm64"
      sha256 "4da2570a6eb7849ea7d193afdb71a3d5e36b9b1682826c3d8a029799c9a0a24c"

      def install
        bin.install "ink-macos-arm64" => "ink"
      end
    else
      url "https://github.com/borghei/ink/releases/download/v0.16.0/ink-macos-amd64"
      sha256 "10131243d69cdeb96ade45d176a21bc4dc4d2023e022e258c57c51d44eda7838"

      def install
        bin.install "ink-macos-amd64" => "ink"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/borghei/ink/releases/download/v0.16.0/ink-linux-arm64"
      sha256 "0d92634a42e41b8385211f092c3c9307047fb947bc91eb894cca036113cbdb03"

      def install
        bin.install "ink-linux-arm64" => "ink"
      end
    else
      url "https://github.com/borghei/ink/releases/download/v0.16.0/ink-linux-amd64"
      sha256 "0f361fc2ae088f58c82554b94308d9dfba4dd43b0ae7e689bdf164a669968a8d"

      def install
        bin.install "ink-linux-amd64" => "ink"
      end
    end
  end

  test do
    assert_match "ink", shell_output("#{bin}/ink --version")
  end
end
