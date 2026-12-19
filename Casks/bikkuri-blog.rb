cask "bikkuri-blog" do
  version "0.1.5"
  sha256 "078aaa0b4974c29585f0e27efcdc15771cc5a50b2502a05df8abe1c0747d5847"

  url "https://github.com/moshi2dev/bikkuri.blog/releases/download/desktop-v#{version}/bikkuri.blog_0.1.5_aarch64.dmg"
  name "bikkuri.blog"
  desc "Generative UI blog client for Nostr"
  homepage "https://github.com/moshi2dev/bikkuri.blog"

  depends_on arch: :arm64

  app "bikkuri.blog.app"

  caveats <<~EOS
    bikkuri.blog is not signed. If macOS refuses to open it, run:
      xattr -dr com.apple.quarantine "#{appdir}/bikkuri.blog.app"
  EOS
end
