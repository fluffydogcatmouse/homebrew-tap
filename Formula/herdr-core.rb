class HerdrCore < Formula
  desc "Terminal runtime for coding agents"
  homepage "https://herdr.dev/core/"

  # Apple silicon is the default target; every other platform overrides below.
  url "https://releases.herdr.dev/core/0.1.23/herdr-core-macos-aarch64.tar.gz"
  version "0.1.23"
  sha256 "42627cb9328d181b80aaa82f64e4f404fd7df12f9f8c723269d7208d5ea76d09"

  license "Apache-2.0"

  livecheck do
    url "https://releases.herdr.dev/core/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  on_macos do
    on_intel do
      url "https://releases.herdr.dev/core/0.1.23/herdr-core-macos-x86_64.tar.gz"
      sha256 "e0fb56a1ed6209bfff082ad78344e2b5847fbe3122db55df355d5bbb4c2a8e33"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.herdr.dev/core/0.1.23/herdr-core-linux-aarch64.tar.gz"
      sha256 "7ea2d4a3ed1d5b8b93331f72666aabf6e219dc73c1791a84ab4ff4a6ef93483d"
    end
    on_intel do
      url "https://releases.herdr.dev/core/0.1.23/herdr-core-linux-x86_64.tar.gz"
      sha256 "c2779a183d8dae5183e08a3492b7fcb24e95d5da26386428365a884a9c02066d"
    end
  end

  def install
    if OS.mac?
      # Ship the whole bundle: macOS keys privacy (TCC) permissions to the
      # bundle's Developer ID signature, not to the path. A bare executable
      # loses camera/mic/disk access again on every upgrade.
      prefix.install "Herdr Core.app"
      bin.install_symlink prefix/"Herdr Core.app/Contents/MacOS/herdr-core" => "herdr-core"
    else
      bin.install "herdr-core"
    end

    # Same binary, second name. Both resolve into the Cellar, so hc
    # recognizes the install as Homebrew-managed and refuses to self-update.
    bin.install_symlink bin/"herdr-core" => "hc"
  end

  def caveats
    <<~EOS
      Don't run `hc update` — Homebrew owns this install, and hc will
      refuse it on its own. Upgrade with:
        brew upgrade herdr-core
    EOS
  end

  test do
    assert_match "hc #{version}", shell_output("#{bin}/herdr-core --version")
  end
end
