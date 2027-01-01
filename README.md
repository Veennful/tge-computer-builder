# tge-computer-builder
An online PC builder developed by TGE Veennful.


## Download (v1.4-beta)

| Device | Download | How to use |
|---|---|---|
| Windows PC | [Windows zip](https://github.com/Veennful/tge-computer-builder/raw/main/downloads/TGE-Computer-Builder-v1.4-beta-Windows.zip) | Unzip and run the .exe. If Windows warns you, choose "More info", then "Run anyway". |
| Android | [APK](https://github.com/Veennful/tge-computer-builder/raw/main/downloads/TGE-Computer-Builder-v1.4-beta.apk) | Open it on your phone and allow installs from that source. |
| Mac, Linux, any desktop browser | [Web zip](https://github.com/Veennful/tge-computer-builder/raw/main/downloads/TGE-Computer-Builder-v1.4-beta-Web.zip) | Unzip and open the .html file. |

Prices in the app are rough US estimates from December 2026. Check current prices before buying.

## Build the Android APK

On a Windows PC with Android Studio installed, download this repo and double-click `build-apk.bat`. It writes `TGE-Computer-Builder-v1.4-beta.apk` next to itself.

## Build the iPhone app

There is no ready-made download: Apple requires building on a Mac and signing with an Apple ID. These steps haven't been tested yet.

- **With a Mac:** open `ios/TGEComputerBuilder.xcodeproj` in Xcode, choose your Apple ID under Signing, plug in your iPhone and press Run.
- **From Windows:** connect this repo to [Codemagic](https://codemagic.io), which reads `codemagic.yaml` and builds an unsigned `.ipa` on a cloud Mac. Install that file with [Sideloadly](https://sideloadly.io).

With a free Apple ID the app stops opening after 7 days until you install it again.

## Editing

The app is one file: `app/src/main/assets/index.html`. The files in `downloads/` are built by hand and don't update automatically.
