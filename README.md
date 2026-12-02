# Xguide iOS (skeleton)

An iPhone skeleton for Xguide, forked from [Telly](https://github.com/johnpc/telly-apple) (MIT).
No Xguide source, playlists, provider URLs or credentials live in this repo.

## Build
Every push to `main` (or **Actions → build-ios → Run workflow**) runs on the
`xcode-27` runner: `xcodegen generate`, then an unsigned `xcodebuild` for
`iphoneos` Release, packaged as `Xguide.ipa` (artifact **Xguide-ipa**). The job fails
if the VLCKit framework is not embedded in the app.

## Install
Download the artifact, unzip it to get `Xguide.ipa`, and sideload with Sideloadly
(it signs with your Apple ID on install; free accounts expire after 7 days).

Bundle ID: `com.ericthomason.xguide.ios`. See NOTICE for attribution.
