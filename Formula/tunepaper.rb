class Tunepaper < Formula
  desc "Desktop with music, events, to-dos and pull requests"
  homepage "https://github.com/CHVEEUN/tunepaper"
  url "https://github.com/CHVEEUN/tunepaper/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "49d0b86264887072372a885987f7e96048e95616df9d3009028818072b32f91b"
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
