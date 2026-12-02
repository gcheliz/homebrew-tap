class Gtunnel < Formula
  desc "TUI-first CLI for GCP IAP tunnels and public URLs via a GCP relay"
  homepage "https://github.com/gcheliz/gtunnel"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gcheliz/gtunnel/releases/download/v0.3.54/gtunnel-macos-arm64-v0.3.54.tar.gz"
      sha256 "978fa5ce23106c3fd1e9478f8ac23d62004ba31e7ba90145172f37176af1b807"
    end
    on_intel do
      url "https://github.com/gcheliz/gtunnel/releases/download/v0.3.54/gtunnel-macos-intel-v0.3.54.tar.gz"
      sha256 "78b93a7a487a5c00e476aca29e787668151897f8ba507bb8f6d8cdc01211dd1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gcheliz/gtunnel/releases/download/v0.3.54/gtunnel-linux-arm64-v0.3.54.tar.gz"
      sha256 "98d6fec15866c7365476b6d7e79148736553b7019acbe71a2883f9e85a00d343"
    end
    on_intel do
      url "https://github.com/gcheliz/gtunnel/releases/download/v0.3.54/gtunnel-linux-amd64-v0.3.54.tar.gz"
      sha256 "52b752c27e5c1e04b775855ad20d278c2f8cd0a091131e1c7cc644b9cc4bec1d"
    end
  end

  def install
    bin.install "gtunnel"
    generate_completions_from_executable(bin/"gtunnel", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gtunnel --version")
  end
end
