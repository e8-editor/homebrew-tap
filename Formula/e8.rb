# Written by update-formula.sh from E8 0.5.25's release; edit the
# script, not this file.
class E8 < Formula
  desc "Editor that works the way Emacs works, extended in TypeScript"
  homepage "https://github.com/e8-editor/e8"
  version "0.5.25"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.25/e8-0.5.25-aarch64-apple-darwin.tar.gz"
      sha256 "645fbafede1305620484e9223497d68d9881432cba732a486a8eaadd1b6651c4"

      resource "app" do
        url "https://github.com/e8-editor/e8/releases/download/v0.5.25/E8-0.5.25-aarch64-apple-darwin.app.tar.gz"
        sha256 "046a00cd4a7237cbf3ec4b96ddb2529e019cf5943f351a59c681493ba3d546ff"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.25/e8-0.5.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97f25739cf875b24f91f8f83dc594d93e94060da211de41d86105676bff26c13"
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
