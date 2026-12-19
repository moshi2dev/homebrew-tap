cask "bikkuri-blog" do
  version "0.1.3"
  sha256 "e47ac40ae9e2582412fc4b082514e7eaf924dd22a1fcfbe4811a763222900ba0"

  url "https://github.com/moshi2dev/bikkuri.blog/releases/download/desktop-v#{version}/bikkuri.blog_0.1.3_aarch64.dmg"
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
