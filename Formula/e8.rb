# Written by update-formula.sh from E8 0.5.28's release; edit the
# script, not this file.
class E8 < Formula
  desc "Editor that works the way Emacs works, extended in TypeScript"
  homepage "https://github.com/e8-editor/e8"
  version "0.5.28"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.28/e8-0.5.28-aarch64-apple-darwin.tar.gz"
      sha256 "63a239d0552451215030e693894fa738a64306542b972f36a4080a1a81243c66"

      resource "app" do
        url "https://github.com/e8-editor/e8/releases/download/v0.5.28/E8-0.5.28-aarch64-apple-darwin.app.tar.gz"
        sha256 "1653b68e054a86c63e77e591333e74de6053938f66e8f73059f49762389ef52f"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/e8-editor/e8/releases/download/v0.5.28/e8-0.5.28-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52548cd8539a9ac5237bda48fc411582408e23fe1d3869b9d218d7502df07295"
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
