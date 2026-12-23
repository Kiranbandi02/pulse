<p align="center">
  <img src="docs/icon.png" width="96" height="96" alt="Pulse app icon">
</p>

<h1 align="center">Pulse</h1>

<p align="center">
  <strong>A friendlier Activity Monitor for macOS.</strong><br>
  Live processor, memory, disk and network in plain English, a menu bar readout, and desktop widgets.
</p>

<p align="center">
  Free and open source · macOS 14+ · Apple silicon and Intel · Read-only
</p>

Pulse is for the moment your Mac feels slow and Activity Monitor looks like a spreadsheet. Overview tells you whether the Mac is healthy, which app is busiest, and what the numbers mean. The process list explains common system names such as Spotlight, iCloud and WindowServer. Pulse only reads statistics: it never quits or changes another app.

## What you get

- **Overview in plain English.** A health summary, live cards for processor, memory, network and disk, and the apps using the most of each.
- **Memory the way people ask about it.** Apps, memory locked by macOS, compressed memory, cache and free space, plus memory pressure and swap.
- **Live network speed.** Download and upload in MB/s or Mbps, a three-minute chart, session totals, and a menu bar readout.
- **Disk space and drive activity.** Free space on each volume, read and write speed, and the apps busiest on disk.
- **A readable process list.** Search, filter by Apps / Background / macOS, and combine helper processes under the app that started them.
- **Menu bar and widgets.** Keep speed, processor or memory in the menu bar. Add a small, medium or large Pulse widget to the desktop.

## Install

On a Mac with macOS 14 Sonoma or later:

```bash
curl -fsSL https://raw.githubusercontent.com/Kiranbandi02/pulse/main/install.sh | bash
```

That command downloads the latest release, copies Pulse to `/Applications`, and opens it. The same command updates an existing install.

Prefer a manual download? Get [Pulse.zip from the latest release](https://github.com/Kiranbandi02/pulse/releases/latest), unzip it, and move `Pulse.app` to Applications. Pulse is signed ad hoc and is not notarized, so a browser download may need right-click → Open the first time. The install command above avoids that prompt.

**Add the widget:** right-click the desktop → Edit Widgets → Pulse.

**Uninstall:**

```bash
curl -fsSL https://raw.githubusercontent.com/Kiranbandi02/pulse/main/install.sh | bash -s -- --uninstall
```

## First launch

1. Pulse opens Overview and places a speed readout in the menu bar.
2. Open Settings (Pulse → Settings, or ⌘,) to launch Pulse at login, choose the menu bar readout, and switch speeds to Mbps.
3. If the menu bar item is missing on a recent macOS, open System Settings → Menu Bar and allow Pulse.

## Privacy and safety

- Pulse reads CPU, memory, disk, network, battery and process statistics on this Mac.
- It makes no network requests, and it has no analytics or accounts.
- It never quits, renices or otherwise controls another process.
- The source is MIT licensed, so you can read exactly what it does.

## Requirements

| | |
| --- | --- |
| macOS | 14 Sonoma or later |
| Macs | Apple silicon and Intel |
| Price | Free |
| Account | None |

## FAQ

**Is this a replacement for Activity Monitor?**  
For everyday questions — is my Mac healthy, what is using memory, how fast is the network — yes. Activity Monitor still has per-app network use, energy impact and the ability to quit a process. Pulse stays read-only on purpose.

**Why does the process list say 100% for one app when the processor card says less?**  
Process CPU is measured against one core. An app using two cores fully can show 200%. The processor card is the share of the whole Mac.

**Why is memory “in use” high even when the Mac feels fine?**  
macOS keeps recent files in memory on purpose. Memory pressure is the better signal: Healthy means macOS still has room to work.

**Do the widgets update every second?**  
macOS decides when desktop widgets refresh. While Pulse is open it asks for a refresh about once a minute. The app window and menu bar update every second.

**Will Pulse work on the Mac App Store?**  
The current build is not sandboxed, because it reads other processes’ statistics. Distribution today is the GitHub release and the install command.

## Build from source

Needs the Xcode Command Line Tools (`xcode-select --install`) and macOS 14 or later. No Xcode project.

```bash
./build.sh            # build/Pulse.app
./build.sh install    # build, copy to /Applications, launch
./build.sh package    # build/Pulse.zip and its SHA-256
```

## Limitations

Pulse does not show GPU load, temperatures, fan speeds, battery health, or per-app network use. Charts cover the last three minutes. Those are the next places the app can grow; the current release focuses on a clear reading of CPU, memory, disk, network and processes.

## License

[MIT](LICENSE) © 2026 Kiran Bandi
