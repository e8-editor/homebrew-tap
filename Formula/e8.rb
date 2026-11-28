# Written by update-formula.sh from E8 0.5.24's release; edit the
# script, not this file.
class E8 < Formula
  desc "Editor that works the way Emacs works, extended in TypeScript"
  homepage "https://github.com/e8-editor/e8"
  version "0.5.24"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.24/e8-0.5.24-aarch64-apple-darwin.tar.gz"
      sha256 "bbe23eff07de461a47ac9d55359fed8d9336f9193eaab0dcb121795d8321e1e2"

      resource "app" do
        url "https://github.com/e8-editor/e8/releases/download/v0.5.24/E8-0.5.24-aarch64-apple-darwin.app.tar.gz"
        sha256 "4e8090373edf9e49869d9727627491a9bc8f20462129a83e6e5a6328423d4c63"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.24/e8-0.5.24-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ddd0d26834e849e4bcd63b0f40bd77af076c4beb9f4dcad27eb8c6feac28a26"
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
