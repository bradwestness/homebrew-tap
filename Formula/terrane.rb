class Terrane < Formula
  desc "Agent-first, SMT-verified systems language for WebAssembly and native AOT"
  homepage "https://terrane.westness.cc/"
  license "MIT"

  depends_on "z3"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v1.2.3/terrane-native-aarch64-apple-darwin.tar.gz"
      sha256 "fefeec60d36d103db031ca055cc02f6bba17acd076fa66669223f58c187134e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v1.2.3/terrane-native-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c7afc5ea24b0268166338925c31d15ce3d9817c4b48146ec21947416900e248"
    end
    on_intel do
      url "https://github.com/bradwestness/terrane/releases/download/v1.2.3/terrane-native-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f52b4c5c224d3d7cb8606431401dfb2b5bb7ebf35ad0c3a4b010ebd9da88a7b"
    end
  end

  def install
    %w[terrane terrane-build terrane-verify terrane-net terrane-mcp].each do |bin_name|
      bin.install bin_name if File.exist?(bin_name)
    end
    pkgshare.install "plates" if Dir.exist?("plates")
  end

  test do
    assert_match "terrane #{version}", shell_output("#{bin}/terrane --version")
    assert_match "std/core", shell_output("#{bin}/terrane std list core")
  end
end
