class Terrane < Formula
  desc "Agent-first, SMT-verified systems language for WebAssembly and native AOT"
  homepage "https://terrane.westness.cc/"
  license "MIT"

  depends_on "z3"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v0.15.0/terrane-native-aarch64-apple-darwin.tar.gz"
      sha256 "12d5f415c9d12f1181d5051e61c290597dd7648318c0d60f5e01fb06a22883be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v0.15.0/terrane-native-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "86813cbc7c26c59150ded03e2be70a002ddfed89a6e61915a346a53e7bd8ed3d"
    end
    on_intel do
      url "https://github.com/bradwestness/terrane/releases/download/v0.15.0/terrane-native-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a56d0f7ed3d5929c53133e4103809c707c9e8fd3caf388bffdc8155e5988a6a4"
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
