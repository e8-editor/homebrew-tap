# Written by update-formula.sh from E8 0.5.21's release; edit the
# script, not this file.
class E8 < Formula
  desc "Editor that works the way Emacs works, extended in TypeScript"
  homepage "https://github.com/e8-editor/e8"
  version "0.5.21"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.21/e8-0.5.21-aarch64-apple-darwin.tar.gz"
      sha256 "e0030f1d084a610a2479756352ab893788f60ba61357590ae4284a08223dfafd"

      resource "app" do
        url "https://github.com/e8-editor/e8/releases/download/v0.5.21/E8-0.5.21-aarch64-apple-darwin.app.tar.gz"
        sha256 "26e77fdb24e335f38e27b3f6ca6918ecc42d860f44e8be8f9e33469d9d2b9f26"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.21/e8-0.5.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "637ff2812eb63c640dda7fa776b80e10e09a13f38d8b9cda23b7c9484a5eaf9c"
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
