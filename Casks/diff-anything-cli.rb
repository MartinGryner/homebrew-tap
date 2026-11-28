cask "diff-anything-cli" do
  version "1.8.1"
  sha256 "03555954348a82ddeb19ad0a062f7c472fa6d1a5bb5c999adcc6ff873bc06823"

  url "https://martingruner.com/downloads/Diff-Anything-Command-Line-Helper-#{version}.pkg"
  name "Diff Anything Command-Line Helper"
  desc "Compare files and folders from Terminal and Git"
  homepage "https://martingruner.com/diff-anything-command-line.html"

  livecheck do
    url :homepage
    regex(/href=.*?Diff-Anything-Command-Line-Helper-(\d+(?:\.\d+)+)\.pkg/i)
  end

  depends_on macos: :ventura

  pkg "Diff-Anything-Command-Line-Helper-#{version}.pkg"

  preflight_steps do
    run "/bin/sh",
        args: [
          "-c",
          <<~SH,
            if [ -e "$1" ] || [ -L "$1" ]; then
              if [ ! -L "$1" ] || [ "$(readlink "$1")" != "$2" ]; then
                printf '%s\n' "$1 already belongs to another installation. Move it aside before installing." >&2
                exit 1
              fi
            fi
          SH
          "check-link",
          "/usr/local/bin/diff-anything",
          "/usr/local/lib/diff-anything/diff-anything",
        ]
  end

  uninstall_preflight_steps do
    run "/bin/sh",
        args: [
          "-c",
          <<~SH,
            if [ -L "$1" ] && [ "$(readlink "$1")" = "$2" ]; then
              /bin/rm -f -- "$1"
            fi
          SH
          "remove-link",
          "/usr/local/bin/diff-anything",
          "/usr/local/lib/diff-anything/diff-anything",
        ],
        sudo: true
  end

  uninstall pkgutil: "com.martingruner.diffanything.command-line-helper"

  caveats <<~EOS
    This installs the diff-anything command for Terminal and Git.
    The signed installer requires an administrator password and installs to
    /usr/local/lib/diff-anything, with a link in /usr/local/bin.

    Install Diff Anything #{version} or later from the Mac App Store for GUI
    comparisons and your purchased Pro features. After buying or restoring Pro,
    open the app once, then run: diff-anything --pro-status

    If another diff-anything command is earlier on PATH, it takes precedence.
    Check with: which -a diff-anything
  EOS
end
