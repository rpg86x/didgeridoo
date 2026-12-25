# Didgeridoo 1.3

A didgeridoo you can play on your keyboard, mouse or touchscreen, for macOS, Windows and any modern browser. Hold to blow the drone, change the shape of your mouth to bring out the overtones, and add toots, barks, howls and tongue accents. Every sound is synthesized live with the Web Audio API, so there are no audio files and the app needs no internet.

**▶ Play it in your browser: https://rpg86x.github.io/didgeridoo/**

![Didgeridoo](logo.png)

The didgeridoo (yidaki) comes from the Aboriginal peoples of northern Australia, who have played it for well over a thousand years. This app is a simple tribute to that sound. The painted bands and dots are plain decoration and do not copy any traditional design.

## Phone or tablet?

One app for phones and tablets: the same APK installs on both and adapts to the screen by itself.

- **Phone:** opens in portrait with all buttons on one screen; the *Phone speaker* mode switches on by itself because a phone speaker can't play the low drone.
- **Tablet:** the same layout, larger; the phone-speaker mode is off.


## What's new in 1.3

- **Clean sound on Android:** some Android phones crackled because the WebView ran out of audio buffer. On Android the app now uses a larger audio buffer, a shorter reverb tail and schedules notes 20 ms ahead. Desktop is unchanged.

## Didgeridoos

| # | Key | Length | Character |
|---|-----|--------|-----------|
| 1 | B1 | ≈ 157 cm | Very deep and slow, for stillness and grounding |
| 2 | C2 | ≈ 148 cm | Dark and full, a calm drone for meditation |
| 3 | D2 | ≈ 132 cm | The all-rounder most players start with |
| 4 | E2 | ≈ 118 cm | Lively and clear, good for rhythm |
| 5 | F2 | ≈ 110 cm | Bright and quick, easy to play fast |
| 6 | G2 | ≈ 98 cm | Short and high, for sharp rhythms |

## Controls

| Key | Action |
|-----|--------|
| `Space` (hold) or press and hold the didgeridoo | Blow the drone |
| `A` `S` `D` `F` `G` (hold) | Blow with a mouth shape: oo, oh, ah, eh, ee |
| Slide over the mouth strip or the didgeridoo | Change the mouth shape smoothly |
| `Z` (hold) | Toot: the overblown trumpet note |
| `X` / `C` | Bark / howl through the tube |
| `V` (hold) | Growl: your voice on top of the drone |
| `J` / `K` | Accents: a hard "ta" / a soft "wah" |
| `W` | Keep droning, with slow mouth movement and breath pulses |
| `R` | Rhythm (set the speed with the Tempo slider) |
| `Esc` or `Backspace` | Silence |
| `<` `>` / `,` `.` / `←` `→` / `1`–`6` | Switch didgeridoo |

Volume, reverb and tempo sliders are at the bottom of the window. The app remembers your settings.

## Languages

English (default) and Dutch, plus German, French and Spanish. Pick another language in the menu at the top right. On first start the app uses your system language if it's available.

## Install (macOS)

[Download Didgeridoo 1.3 for Mac](https://github.com/rpg86x/didgeridoo/raw/refs/heads/macos/Didgeridoo-1.3-macOS.zip) · Apple silicon and Intel · macOS 13 or later

Unzip the download, drag Didgeridoo.app to Applications and open it. Choose a pitch in the Tuning menu or press 1–6. Hold Space to play, or click and drag along the instrument to shape the sound. Escape stops the drone, rhythm and song playback.

This offline app is ad hoc signed and has not been notarized by Apple. macOS may block the downloaded app.

### Build and test

With the Xcode Command Line Tools installed, run `bash macos/build.sh` from the repository root. Run `build/Didgeridoo.app/Contents/MacOS/Didgeridoo --test` for muted tests of the six tunings, simulated mouse and keyboard input, and song controls using temporary settings.

## Install (Windows)

1. Download this repository (**Code → Download ZIP**) and unzip it.
2. Double-click `launch.vbs`. The app opens in its own Microsoft Edge window.

You can also open `index.html` in any modern browser, including on a phone or tablet.

## Android

The `android` folder wraps the same `index.html` in a small full-screen app (`nl.didgeridoo.app`, Android 8 or newer). Build it on Windows with the Android SDK and Android Studio installed:

```
android\build.ps1 -Install
```

The script needs no Gradle. It creates its own signing key in `android\data` on the first run and writes the APK to `android\out`.

## Support

If you enjoy playing, you can [buy me a coffee ☕](https://urbantechmonk.gumroad.com/coffee).

---

## Nederlands

Een didgeridoo die je bespeelt met toetsenbord, muis of touchscreen, zonder internet. Houd `Spatie` of de didgeridoo ingedrukt om te blazen, verander de mondstand met `A`–`G` of door te schuiven, en voeg met `Z X C V` een toeter, blaf, huil of grom toe. Met `W` speelt hij vanzelf door en met `R` start je een ritme. Start de app door te dubbelklikken op `launch.vbs`. De taal kies je rechtsboven.

## License

MIT, see [LICENSE](LICENSE).
