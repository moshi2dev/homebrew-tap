cask "bikkuri-blog" do
  version "0.1.2"
  sha256 "b2f2aacf2f5900b1d8b89b7b10edeea16eaf052f24702ae5f944dbff6a67f850"

  url "https://github.com/moshi2dev/bikkuri.blog/releases/download/desktop-v#{version}/bikkuri.blog_0.1.2_aarch64.dmg"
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
