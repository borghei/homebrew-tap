class Ink < Formula
  desc "A terminal markdown reader that actually looks good"
  homepage "https://github.com/borghei/ink"
  version "0.17.2"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/borghei/ink/releases/download/v0.17.2/ink-macos-arm64"
      sha256 "5bec7ba9652da020ed5ba49e678d8ae351d7938a8a9a61331d5d4a0432f91944"

      def install
        bin.install "ink-macos-arm64" => "ink"
      end
    else
      url "https://github.com/borghei/ink/releases/download/v0.17.2/ink-macos-amd64"
      sha256 "9bdd53132be51d4fbec31d6e60ba26fbb2b4c3d75f8a82d18b89d9b5230418ab"

      def install
        bin.install "ink-macos-amd64" => "ink"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/borghei/ink/releases/download/v0.17.2/ink-linux-arm64"
      sha256 "23ca42af6f827c07c079810e3072e122d56d64d360907d479dfc22b93471b54c"

      def install
        bin.install "ink-linux-arm64" => "ink"
      end
    else
      url "https://github.com/borghei/ink/releases/download/v0.17.2/ink-linux-amd64"
      sha256 "78fa45db5632d3fd2f3341844d69f3ac10f3927cdbe9619cf9c1d9d49723afdb"

      def install
        bin.install "ink-linux-amd64" => "ink"
      end
    end
  end

  test do
    assert_match "ink", shell_output("#{bin}/ink --version")
  end
end
