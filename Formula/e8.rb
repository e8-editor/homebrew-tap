# Written by update-formula.sh from E8 0.5.22's release; edit the
# script, not this file.
class E8 < Formula
  desc "Editor that works the way Emacs works, extended in TypeScript"
  homepage "https://github.com/e8-editor/e8"
  version "0.5.22"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.22/e8-0.5.22-aarch64-apple-darwin.tar.gz"
      sha256 "b824550a8a27da7f440cda4d0acb9ee1d5a33e155372f04d6cb98d62dc3e6f87"

      resource "app" do
        url "https://github.com/e8-editor/e8/releases/download/v0.5.22/E8-0.5.22-aarch64-apple-darwin.app.tar.gz"
        sha256 "30a4605a8ab3be930b60a7f8e3cf8926e78f5098e46fcb33a4431b9dcf1e8d7e"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.22/e8-0.5.22-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d40447e49894b779d5e601df7963255cd9c3d5f33dafc686e9f4fb6cd27dbaa9"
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
