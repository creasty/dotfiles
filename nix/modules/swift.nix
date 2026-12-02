# Tools for Cocoa development, and Xcode (an App Store app) set up for building and the iOS Simulator
{
  config,
  lib,
  ...
}:
{
  homebrew.brews = [
    "carthage" # Decentralized dependency manager for Cocoa (not in nixpkgs)
  ];

  # After Homebrew Bundle has installed Xcode. The iOS Simulator's runtime, about 8 GB, is left to
  # `xcodebuild -downloadPlatform iOS`.
  system.activationScripts.postActivation.text = lib.mkIf config.dotfiles.appStore ''
    # The Command Line Tools, which Homebrew's installer installs, stay the developer directory until Xcode is selected
    case "$(xcode-select --print-path 2> /dev/null || true)" in
      *.app/Contents/Developer) ;;
      *)
        echo >&2 'Selecting Xcode...'
        xcode-select --switch /Applications/Xcode.app
        ;;
    esac
    if ! xcodebuild -license check > /dev/null 2>&1; then
      echo >&2 "Accepting Xcode's license..."
      xcodebuild -license accept
    fi
    # CoreSimulator among them
    if ! xcodebuild -checkFirstLaunchStatus > /dev/null 2>&1; then
      echo >&2 "Installing Xcode's first-launch components..."
      xcodebuild -runFirstLaunch
    fi
  '';
}
