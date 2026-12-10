class HtmlViewer < Formula
  desc "Always-on-top macOS window for viewing HTML, Markdown files and URLs from the CLI"
  homepage "https://github.com/zdennis/html-viewer"
  url "https://github.com/zdennis/html-viewer/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "a654b5a6897489f7c1de8003b86c752ca7040cf59fcb2c0db09b51eca9fbea94"
  license "MIT"

  # Keep @rpath install names intact so Homebrew's relocation doesn't rewrite
  # the Electron Framework dylib IDs with paths that don't fit their headers.
  preserve_rpath

  depends_on :macos
  depends_on "node"

  on_arm do
    resource "electron" do
      url "https://github.com/electron/electron/releases/download/v45.7.0/electron-v45.7.0-darwin-arm64.zip"
      sha256 "6ccded869a1211225ae94258a0988429fe02aedbdafd979e09fb91c9445a01b3"
    end
  end

  on_intel do
    resource "electron" do
      url "https://github.com/electron/electron/releases/download/v45.7.0/electron-v45.7.0-darwin-x64.zip"
      sha256 "1c1610dd4f2176690ad8b89a4db62f1beef155c05db372bd5c5c4493f5bc3091"
    end
  end

  def install
    # Skip Electron's postinstall download — we supply the binary ourselves
    ENV["ELECTRON_SKIP_BINARY_DOWNLOAD"] = "1"
    system "npm", "install"

    # Place the pre-downloaded Electron binary where the npm package expects it
    electron_dist = buildpath/"node_modules/electron/dist"
    electron_dist.mkpath
    resource("electron").stage { electron_dist.install Dir["*"] }
    # Write the path.txt file that electron/index.js requires to locate the binary
    (buildpath/"node_modules/electron/path.txt").write "Electron.app/Contents/MacOS/Electron"

    # Rewire libffmpeg.dylib to be found via @rpath (the Electron Framework
    # already loads it as "@rpath/libffmpeg.dylib" and has @loader_path/Libraries
    # in its rpaths). Its @loader_path dylib ID would otherwise be rewritten by
    # Homebrew's relocation to a path too long for its Mach-O header
    # (MachO::HeaderPadError). Re-sign afterwards since the edit invalidates
    # the binary's ad-hoc signature.
    libffmpeg = electron_dist/"Electron.app/Contents/Frameworks/Electron Framework.framework/Versions/A/Libraries/libffmpeg.dylib"
    system "install_name_tool", "-id", "@rpath/libffmpeg.dylib", libffmpeg
    system "codesign", "--force", "--sign", "-", libffmpeg

    libexec.install Dir["*"]

    (bin/"html-viewer").write <<~BASH
      #!/bin/bash
      exec node "#{libexec}/bin/html-viewer" "$@"
    BASH
  end

  test do
    assert_match "Usage: html-viewer", shell_output("#{bin}/html-viewer --help")
  end
end
