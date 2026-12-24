class Untypo < Formula
  desc "See the typo fix before you press Enter, in your normal Bash"
  homepage "https://github.com/seberatolmez/untypo"
  license "MIT"

  on_macos do
    # macOS ships Bash 3.2; untypo needs 4.4 or newer.
    depends_on "bash"

    on_arm do
      url "https://github.com/seberatolmez/untypo/releases/download/v0.3.2/untypo-darwin-arm64"
      sha256 "8cfb4d0e362e79257e4f21dadcfb48c58b8d6c3520b5d2abb0d24c7ae1dc89ff"
    end
    on_intel do
      url "https://github.com/seberatolmez/untypo/releases/download/v0.3.2/untypo-darwin-x86_64"
      sha256 "d9a4ee1a9d4323ce7ec39f1a57045237eb48061c8130bc7a662069dec43e41aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seberatolmez/untypo/releases/download/v0.3.2/untypo-linux-aarch64"
      sha256 "e863276732c55753567bfd1c6e0e9da555e410e13d914c165e786dad1ba624d6"
    end
    on_intel do
      url "https://github.com/seberatolmez/untypo/releases/download/v0.3.2/untypo-linux-x86_64"
      sha256 "0ab16f3a13d8af2feb66998bc53c43c2d47f0ff8812e50c3d7a9a87ddadde870"
    end
  end

  def install
    bin.install Dir["untypo-*"].first => "untypo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/untypo --version")
  end
end
