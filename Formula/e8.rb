# Written by update-formula.sh from E8 0.5.29's release; edit the
# script, not this file.
class E8 < Formula
  desc "Editor that works the way Emacs works, extended in TypeScript"
  homepage "https://github.com/e8-editor/e8"
  version "0.5.29"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.29/e8-0.5.29-aarch64-apple-darwin.tar.gz"
      sha256 "6105c9f695f2e79f5d0381a83ad86309bfc73bad42dce0cb84532d0bd66e7dfe"

      resource "app" do
        url "https://github.com/e8-editor/e8/releases/download/v0.5.29/E8-0.5.29-aarch64-apple-darwin.app.tar.gz"
        sha256 "d04d591762c1b1fbdb2db01b33c2286762f2a883d8ca88262a5970c2a96a4129"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.29/e8-0.5.29-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3e22f8e261a814557a813517dd3ea9c149efbc1aa374b22da2edf299fd95469"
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
