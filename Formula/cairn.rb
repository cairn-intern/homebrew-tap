class Cairn < Formula
  desc "Terminal-based coding agent, built by Cairn"
  homepage "https://github.com/cairn/cairn"
  version "0.5.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/cairn/cairn/releases/download/v0.5.3/cairn-code-macos-aarch64"
      sha256 "79d93ee99a8c1379b4a17bd8ed1ae33f23a78337ba67400740c48942225dbcf8"
    end
    on_intel do
      url "https://github.com/cairn/cairn/releases/download/v0.5.3/cairn-code-macos-x86_64"
      sha256 "bdbe9786353468697d74dee63e5f029c4491ef9b340f921ac1646fa297cd473a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cairn/cairn/releases/download/v0.5.3/cairn-code-linux-aarch64"
      sha256 "cfca9058084175fcdd48f51534da6b198e2c49a28e0bfe13d305b06c75fbd93c"
    end
    on_intel do
      url "https://github.com/cairn/cairn/releases/download/v0.5.3/cairn-code-linux-x86_64"
      sha256 "ec9a2264af34c2d0d22800e3ec243bc36bb186de0e86981fc5b3da919727ea8c"
    end
  end

  def install
    asset = Dir["cairn-code-*"].first
    bin.install asset => "cairn"
    # Claim the generic `agent` name too, as a symlink so upgrades keep
    # it pointing at the current binary.
    bin.install_symlink "cairn" => "agent"
  end

  def caveats
    <<~EOS
      Cairn self-updates with `cairn update`. If you installed it with
      Homebrew, prefer `brew upgrade cairn` so Homebrew stays in charge
      of the binary.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cairn --version")
    assert_match version.to_s, shell_output("#{bin}/agent --version")
  end
end
