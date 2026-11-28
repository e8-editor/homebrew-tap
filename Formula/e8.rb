# Written by update-formula.sh from E8 0.5.23's release; edit the
# script, not this file.
class E8 < Formula
  desc "Editor that works the way Emacs works, extended in TypeScript"
  homepage "https://github.com/e8-editor/e8"
  version "0.5.23"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.23/e8-0.5.23-aarch64-apple-darwin.tar.gz"
      sha256 "eda9425a809835cb4bfc482df295670e1d82a4d03180de93b14b1fa0ccc98633"

      resource "app" do
        url "https://github.com/e8-editor/e8/releases/download/v0.5.23/E8-0.5.23-aarch64-apple-darwin.app.tar.gz"
        sha256 "4a6cda10848398e8346cd79e5d70d7cc96bdd4cd1e93db0b9929ce3e3a5cf75b"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.23/e8-0.5.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5c72bc2832c1e30da89588357a5cd60db361e8f69813c9a25a449cc4d5d2e4a"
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
