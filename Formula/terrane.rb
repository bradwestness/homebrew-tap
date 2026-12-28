class Terrane < Formula
  desc "Agent-first, SMT-verified systems language for WebAssembly and native AOT"
  homepage "https://terrane.westness.cc/"
  license "MIT"

  depends_on "z3"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v0.16.0/terrane-native-aarch64-apple-darwin.tar.gz"
      sha256 "dd9a432cc4b472295c1e0354ae4dd0250614be116ba582c2afaac233865644a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v0.16.0/terrane-native-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b59b547058f56f9f7ce57cf49bc752f91a496dbe24ad5bd635c13c514a56c008"
    end
    on_intel do
      url "https://github.com/bradwestness/terrane/releases/download/v0.16.0/terrane-native-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c6c4b08c79adfce4ac213e81049c12f32a8859022abdfe47c724f202698e890"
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
