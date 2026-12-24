class Untypo < Formula
  desc "See the typo fix before you press Enter, in your normal Bash"
  homepage "https://github.com/seberatolmez/untypo"
  license "MIT"

  on_macos do
    # macOS ships Bash 3.2; untypo needs 4.4 or newer.
    depends_on "bash"

    on_arm do
      url "https://github.com/seberatolmez/untypo/releases/download/v0.3.1/untypo-darwin-arm64"
      sha256 "ceb6a351950bd6b0bf2148ab5c16382ffd3470326e5f9ebdd82d9cb9ff2bf905"
    end
    on_intel do
      url "https://github.com/seberatolmez/untypo/releases/download/v0.3.1/untypo-darwin-x86_64"
      sha256 "963a0ca900bee980512acbcda41f1c7d8b2f577ab3ee795bc3f128747228be85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seberatolmez/untypo/releases/download/v0.3.1/untypo-linux-aarch64"
      sha256 "42e7301bbd2459930988a7cd7ba6f36d2b11f2903f82f096907e6db8c009ffa0"
    end
    on_intel do
      url "https://github.com/seberatolmez/untypo/releases/download/v0.3.1/untypo-linux-x86_64"
      sha256 "baec923e622736187e48fb63d68c6b04f3c211cd778f7f4c37ef50ce092a548c"
    end
  end

  def install
    bin.install Dir["untypo-*"].first => "untypo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/untypo --version")
  end
end
