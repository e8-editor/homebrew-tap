# Written by update-formula.sh from E8 0.5.26's release; edit the
# script, not this file.
class E8 < Formula
  desc "Editor that works the way Emacs works, extended in TypeScript"
  homepage "https://github.com/e8-editor/e8"
  version "0.5.26"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.26/e8-0.5.26-aarch64-apple-darwin.tar.gz"
      sha256 "35b48f7239b8481f86c62d2e0bbddb2c05216f2dddfacf401c84bfa60029d050"

      resource "app" do
        url "https://github.com/e8-editor/e8/releases/download/v0.5.26/E8-0.5.26-aarch64-apple-darwin.app.tar.gz"
        sha256 "8dd63f3ce8d34cc6d5591c7a90902298aa3f2946c0c30ef964fc92d057797e82"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.26/e8-0.5.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "067a1db327c7e7531d3122ae8bc5b086e1b4da26b5648ccaa51ff8eceff397b5"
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
