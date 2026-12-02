#!/usr/bin/env bats
#
# Tools for Cocoa development (nix/modules/swift.nix)

load helper

@test "carthage is installed and runs" {
  assert_formulae carthage
  run -0 "$HOMEBREW_PREFIX/bin/carthage" version
}

@test "Xcode is selected, its license accepted and its first-launch components installed" {
  [ "$(manifest '.appStore.install')" = true ] || skip 'this configuration installs no Xcode'
  run -0 xcode-select --print-path
  assert_output --regexp '\.app/Contents/Developer$'
  run -0 xcodebuild -license check
  run -0 xcodebuild -checkFirstLaunchStatus
}
