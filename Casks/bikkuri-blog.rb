cask "bikkuri-blog" do
  version "0.1.4"
  sha256 "ebc83d7c88fb2bab2fa9edcbb0abd78612c9730358d8d9ce64cd137b371bbca3"

  url "https://github.com/moshi2dev/bikkuri.blog/releases/download/desktop-v#{version}/bikkuri.blog_0.1.4_aarch64.dmg"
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
