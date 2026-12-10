# Written by update-formula.sh from E8 0.5.30's release; edit the
# script, not this file.
class E8 < Formula
  desc "Editor that works the way Emacs works, extended in TypeScript"
  homepage "https://github.com/e8-editor/e8"
  version "0.5.30"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.30/e8-0.5.30-aarch64-apple-darwin.tar.gz"
      sha256 "b47b25f7434e3376933a154b1962af9801f445cb4c3c638e47f2ddcf409363e4"

      resource "app" do
        url "https://github.com/e8-editor/e8/releases/download/v0.5.30/E8-0.5.30-aarch64-apple-darwin.app.tar.gz"
        sha256 "2319a4a4ec7572a79f5431a39f0bba323ab02c8c884ed8d99d7b1478a73ddc40"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.30/e8-0.5.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86db21ea8412a9a6484251e130885ca7aa4c100afe06be479e5d1c39f149ebc5"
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
