# Written by update-formula.sh from E8 0.5.20's release; edit the
# script, not this file.
class E8 < Formula
  desc "Editor that works the way Emacs works, extended in TypeScript"
  homepage "https://github.com/e8-editor/e8"
  version "0.5.20"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.20/e8-0.5.20-aarch64-apple-darwin.tar.gz"
      sha256 "0d49fc7552acd01217552a2fec453787965eefbb98a180adcac71a4dc7bb40c6"

      resource "app" do
        url "https://github.com/e8-editor/e8/releases/download/v0.5.20/E8-0.5.20-aarch64-apple-darwin.app.tar.gz"
        sha256 "e6633556169b8f13b398f9f76388b26ebd325ea94e4ebe30dc2bf76359a76801"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.20/e8-0.5.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd8db417a22bfe12ed33e42b315d854a7c547b5e870d409b559bf381009706ad"
    end
  end

  def install
    bin.install "e8", "e8-mcp"
    # Homebrew strips the one folder at the top of the tarball, E8.app,
    # when it unpacks it, so the app is staged into a folder of that name.
    resource("app").stage(prefix/"E8.app") if OS.mac? && resources.any? { |r| r.name == "app" }
  end

  def caveats
    return unless (opt_prefix/"E8.app").exist?

    <<~EOS
      The window version is E8.app, in #{opt_prefix}. To open it from
      Launchpad and Spotlight, link it into /Applications:
        ln -sf #{opt_prefix}/E8.app /Applications/E8.app
    EOS
  end

  test do
    output = shell_output("#{bin}/e8 --batch --eval 'e8.message(e8.variable(\"e8-version\"))' 2>&1")
    assert_equal version.to_s, output.strip
  end
end
