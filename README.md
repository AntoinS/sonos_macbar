<div align="center">
  <img src="Resources/AppIcon/app-icon.png" alt="Sonos Macbar" width="180" height="180" />

  <h1>Sonos Macbar</h1>

  <p>
    Quick Sonos control from your macOS menu bar.<br />
    Small, native, and designed to stay out of your way.
  </p>

  <p>
    <a href="#features">Features</a> ·
    <a href="#screenshots">Screenshots</a> ·
    <a href="#private-mode">Private mode</a> ·
    <a href="#privatmodus">Privatmodus</a> ·
    <a href="#install">Install</a> ·
    <a href="#uninstall">Uninstall</a>
  </p>

  <p>
    <img src="https://img.shields.io/badge/macOS-14%2B-111827?style=for-the-badge&logo=apple&logoColor=white" alt="macOS 14 or later" />
    <img src="https://img.shields.io/badge/Swift-SwiftUI-F05138?style=for-the-badge&logo=swift&logoColor=white" alt="Swift and SwiftUI" />
    <img src="https://img.shields.io/badge/app-menu%20bar-2563EB?style=for-the-badge" alt="Menu bar app" />
  </p>
</div>

## Features

- 🔊 Control speaker volume directly from the menu bar
- 📡 See the current playback source at a glance
- 🔁 Keep the volume slider in sync with external remote changes
- 🔇 Mute your Sonos with one click
- 🏠 Switch between local network and Sonos Cloud control in Settings
- 🎚️ Adjust bass, treble and loudness in a dedicated Equalizer view. Rooms with a bonded Sonos Sub or Sub Mini also get a Sub level slider.
- 🗣️ Toggle Voice enhancement
- 🌙 Toggle Night mode
- 🏠 Choose between Sonos rooms
- 🔐 Sign in once through the official Sonos OAuth flow
- 📖 Follow the private mode guide in English or German to limit guest access
- 🔑 Store credentials securely in the macOS Keychain

## Screenshots

<div align="center">
  <img src="assets/screenshots/control-panel.png" width="350" align="top" alt="Living Room controls with TV audio, volume, Voice and Night" />
  &nbsp;&nbsp;
  <img src="assets/screenshots/connect.png" width="350" align="top" alt="Connect Sonos Macbar to a Sonos account" />
</div>

<div align="center">
  <img src="assets/screenshots/equalizer.png" width="350" align="top" alt="Equalizer view with bass, treble, Sub level and loudness controls" />
  &nbsp;&nbsp;
  <img src="assets/screenshots/settings.png" width="350" align="top" alt="Settings with Fine-tune volume, Control Mode and the collapsed private mode guide" />
</div>

## How it works

1. Start **Sonos Macbar**.
2. Click the Sonos icon in the macOS menu bar.
3. In **Settings**, choose **Local** or **Cloud** under
   **Control Mode**. Select the info icon to see how the modes differ.
4. Control your speaker without opening the full Sonos app.

Closing the menu from Settings, the guide or the Equalizer takes you back to
the main panel the next time you open it. Your room and preferences stay selected.

In **Local** mode, Macbar discovers and controls speakers on your home network
without Sonos sign-in. While the popover is open, it checks volume and mute
about every half second and checks the source and home theater modes about
every two seconds.

In **Cloud** mode, connect your Sonos account in the browser. Macbar keeps the
connection in the macOS Keychain and uses longer polling intervals.

Enable **Settings → Fine-tune volume** (**Lautstärke feinjustieren** in German)
to give volume levels 0–50 the first 70% of the slider. The remaining 30% covers levels 50–100.
The default is linear. Switching scales leaves the current volume unchanged.

Select the **Equalizer** icon next to Settings to open the EQ for the selected
room. Bass, treble and Sub level use the same slider design as the volume
control. Select **×** to return to the control panel.

For local control and the equalizer, your Mac and Sonos speaker must be on the
same local network. If prompted,
allow local network access under **System Settings → Privacy & Security →
Local Network**.

## Private mode

Open **Settings → Set up private mode** in Macbar for a quick reference.
Macbar shows instructions only. You make the changes in the Sonos app.

1. On your phone or tablet, open **Sonos → Account → Privacy & Security**.
2. Under **Connection Security**, turn **Authentication on**, leave **UPnP on**
   and turn **Guest Access off**.
3. Check Spotify Connect and AirPlay on your own devices. If possible, compare
   with another account on the same Wi-Fi.

This limits guest control. Other UPnP apps on your network can still control
Sonos. Macbar needs UPnP for Local mode. The Equalizer also needs it in Cloud mode.
AirPlay and Spotify Connect may also stop working on your own devices.
[Sonos explains how these settings affect access](https://support.sonos.com/en-us/article/adjust-connection-security-settings).

**If your speaker disappears from Spotify**, link your Spotify account to Sonos
and try playing a Spotify track in the Sonos app. Check Spotify’s device list
again later, including devices on other networks. In one test, the room reappeared
for the main account but stayed hidden on a second account. Results can vary.
[Spotify Connect troubleshooting](https://support.spotify.com/us/article/spotify-connect/).

## Privatmodus

Öffne in Macbar **Einstellungen → Privatmodus einrichten**. Dort findest du
die Anleitung. Die Einstellungen änderst du selbst in der Sonos-App.

1. Öffne auf dem Handy oder Tablet **Sonos → Account → Datenschutz und Sicherheit**.
2. Wähle unter **Sicherheit von Verbindungen** für **Authentifizierung** und
   **UPnP** jeweils **Ein** und für **Gästezugang** **Aus**.
3. Prüfe Spotify Connect und AirPlay auf deinen Geräten und möglichst auch
   mit einem anderen Konto im selben WLAN.

So schränkst du den Gastzugriff ein. Andere UPnP-Apps im Heimnetz können Sonos
weiterhin steuern. Macbar braucht UPnP für die lokale Steuerung und auch im
Cloud-Modus für den Equalizer. AirPlay und Spotify Connect können auf deinen
eigenen Geräten ausfallen.
[Sonos erklärt die Verbindungssicherheit](https://support.sonos.com/de-de/article/adjust-connection-security-settings).

**Fehlt der Lautsprecher in Spotify?** Verknüpfe dein Spotify-Konto mit Sonos
und starte in der Sonos-App einen Spotify-Titel. Prüfe später die Geräteliste
in Spotify. Bei einem Test tauchte der Raum unter **„In einem anderen Netzwerk“**
beim eigenen Konto wieder auf. Auf dem Testkonto blieb er unsichtbar.
Das kann je nach Einrichtung anders sein.
[Hilfe zu Spotify Connect](https://support.spotify.com/de/article/spotify-connect/).

<div align="center">
  <img src="assets/screenshots/private-mode-en.png" width="350" align="top" alt="Set up private mode in English with the three recommended Sonos settings" />
  &nbsp;&nbsp;
  <img src="assets/screenshots/private-mode-de.png" width="350" align="top" alt="Geöffnete Anleitung „Privatmodus einrichten“ mit den drei empfohlenen Sonos-Einstellungen" />
</div>

## Install

The prebuilt release requires an Apple silicon Mac with macOS 14 or later.

Download the Sonos Macbar ZIP from [GitHub Releases](https://github.com/AntoinS/sonos_macbar/releases/latest),
then move the extracted app to Applications.

Install with Homebrew:

```bash
brew tap AntoinS/sonos_macbar \
  https://github.com/AntoinS/sonos_macbar.git
brew install --cask antoins/sonos_macbar/sonos-macbar
```

### First launch on macOS

The current release is not yet signed and notarized by Apple. If macOS shows
the message that Apple cannot check **Sonos Macbar**, open **System Settings →
Privacy & Security** and click **Open Anyway**. Confirm the dialog once; future
launches should work normally on that Mac.

Alternatively, after installing with Homebrew, run:

```bash
xattr -dr com.apple.quarantine "/Applications/Sonos Macbar.app"
open "/Applications/Sonos Macbar.app"
```

This one-time step removes the download quarantine from the local copy.

### Build manually

Use Xcode 26 or later to compile the [Icon Composer project](Resources/AppIcon.icon) with the app.

```bash
bash scripts/build_app.sh
```

Copy it to Applications:

```bash
cp -R "dist/Sonos Macbar.app" /Applications/
```

Then open **Sonos Macbar** from `/Applications`. It runs as a menu bar app and
does not open a normal Dock window.

### Updates

Sonos Macbar checks for updates at launch and daily while it runs. Open
**Settings → Updates** and select **Check** to look for a new version at any time.
When an update is available, the button turns blue and reads **Update**.
Selecting it downloads and verifies the signed GitHub release, shows its
progress, installs the update, and reopens Sonos Macbar.

If you’re using version 0.2.1 or older, install the latest GitHub ZIP once to
switch to the in-app updater. Quit Sonos Macbar before replacing the app in
Applications.

See [GitHub Releases](https://github.com/AntoinS/sonos_macbar/releases) for
patch notes and downloads.

## Uninstall

If installed with Homebrew:

```bash
brew uninstall --cask sonos-macbar
```

If installed manually, remove **Sonos Macbar.app** from `/Applications`.

## License

Sonos Macbar is available under the MIT License. See [LICENSE](LICENSE).

<div align="center">
  <sub>Built with SwiftUI for macOS.</sub>
</div>
