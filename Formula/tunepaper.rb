class Tunepaper < Formula
  desc "Desktop with music, events, to-dos and pull requests"
  homepage "https://github.com/CHVEEUN/tunepaper"
  url "https://github.com/CHVEEUN/tunepaper/archive/refs/tags/v1.2.2.tar.gz"
  sha256 "b8c143812ab56e6e408c04c6117e2d2db96a0d439fdf9d8888a9ef50bb0221de"
  license all_of: ["MIT", "BSD-3-Clause", "OFL-1.1"]

  depends_on macos: :sonoma

  # Rewriting library IDs would break the signature of the app bundle.
  preserve_rpath

  def install
    system "bash", "build.sh", "--output", prefix
    (bin/"tunepaper").write <<~SH
      #!/bin/bash
      exec open "#{opt_prefix}/Tunepaper.app"
    SH
  end

  def caveats
    <<~EOS
      Open the app with:
        tunepaper
      macOS will ask for access to your calendars and to Spotify.
      It may ask again after an upgrade.
    EOS
  end

  test do
    assert_path_exists prefix/"Tunepaper.app/Contents/MacOS/Tunepaper"
    system "codesign", "--verify", "--deep", "--strict", prefix/"Tunepaper.app"
  end
end
