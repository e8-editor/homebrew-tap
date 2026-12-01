# Written by update-formula.sh from E8 0.5.27's release; edit the
# script, not this file.
class E8 < Formula
  desc "Editor that works the way Emacs works, extended in TypeScript"
  homepage "https://github.com/e8-editor/e8"
  version "0.5.27"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.27/e8-0.5.27-aarch64-apple-darwin.tar.gz"
      sha256 "02b60d5489cad0746ec5da80b2c4b65b25a513bbeae342c11769f5da2a143582"

      resource "app" do
        url "https://github.com/e8-editor/e8/releases/download/v0.5.27/E8-0.5.27-aarch64-apple-darwin.app.tar.gz"
        sha256 "dd0f5fb5c3c0811e83d9e6c63ceee9b7c5ad0a413c75e71f01a34fc1d74225a8"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.27/e8-0.5.27-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "85b577f27db950abe1be534afc30b9b67b727250b1f9b6e8e4501279ffe8ffc4"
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
