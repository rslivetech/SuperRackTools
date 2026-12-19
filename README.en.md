<div align="center">
  <img src="assets/app_icon.png" alt="SuperRackTools app icon" width="112" />
  <h1>SuperRackTools</h1>
  <p><strong>Easily batch-edit SuperRack sessions</strong></p>
  <p>
    <img src="https://img.shields.io/badge/Platform-macOS%20%7C%20Windows-5265a8" alt="macOS and Windows" />
    <img src="https://img.shields.io/badge/Arch-Apple%20Silicon%20%7C%20Intel%20%7C%20ARM64-357a68" alt="Supported architectures" />
    <img src="https://img.shields.io/badge/License-GPL--3.0-7c5aa6" alt="GNU GPL v3.0" />
  </p>
  <p><a href="README.md">中文</a> | <strong>English</strong></p>
</div>

SuperRackTools is a desktop tool for editing Waves SuperRack `.sprk` sessions. You can organize channel names, batch-adjust Snapshot states, and manage User Presets in one place, then save the result as a new session file.
<a href="assets/screenshots/home-empty.png"><img src="assets/screenshots/home-empty.png" alt="SuperRackTools empty home screen" width="100%" /></a>

## Features

<table>
  <tr>
    <td width="50%" align="center">
      <a href="assets/screenshots/create-session.png"><img src="assets/screenshots/create-session.png" alt="Create session screen for importing channel names and Snapshot names" width="100%" /></a>
      <br /><strong>Create Session</strong><br />Import channel names from plain text or CSV, and optionally add multiple Snapshots.
    </td>
    <td width="50%" align="center">
      <a href="assets/screenshots/channel-names.png"><img src="assets/screenshots/channel-names.png" alt="Batch channel name editing screen" width="100%" /></a>
      <br /><strong>Channel Names</strong><br />Batch-add prefixes/suffixes, numbering, find and replace, or paste a single column from Excel.
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <a href="assets/screenshots/status-matrix.png"><img src="assets/screenshots/status-matrix.png" alt="Snapshot status matrix screen" width="100%" /></a>
      <br /><strong>Status Matrix</strong><br />View and batch-adjust Rack On/Off, Recall Safe, and plugin Bypass in one place.
    </td>
    <td width="50%" align="center">
      <a href="assets/screenshots/user-presets.png"><img src="assets/screenshots/user-presets.png" alt="User Presets management screen" width="100%" /></a>
      <br /><strong>User Presets</strong><br />Reorder, duplicate, rename, or delete user presets, and import from or export to XPS files.
    </td>
  </tr>
</table>

## Safe Editing

- **Original file preserved**: Changes are saved as a new `.sprk` file and never overwrite the original session you opened.
- **Pre-save checks**: After writing, SQLite integrity and foreign-key relationships are verified.
- **Avoid editing in-use sessions**: Checks for WAL, SHM, and journal files and warns if a database may still be open in SuperRack.

## Download & Install

Go to the [Releases page](../../releases/latest) and choose the package for your OS and CPU architecture:

- **macOS**: Download the Universal DMG, open it, and drag SuperRackTools to Applications. It supports both Apple Silicon and Intel Macs.
- **Windows x64 / ARM64**: Download and run the MSI installer for your architecture, then launch from the Start Menu. You can also download the portable ZIP, extract it, and run `SuperRackTools.exe`; keep the entire extracted folder intact because the app requires the bundled runtime libraries and `data/` folder alongside the executable.

The macOS build is self-signed. On first launch, macOS may warn that the developer cannot be verified; make sure the app was downloaded from the project's Releases page.

## Quick Start

1. Launch SuperRackTools and select a `.sprk` session. On macOS, you can also open `.sprk` files directly with the app from Finder.
2. Make your edits in the Channel Names, Status Matrix, or User Presets sections. Switch Snapshots or use batch-editing tools as needed.
3. Choose a save location to save the modified session as a new file.
4. Open the new file in SuperRack to verify the results; your original session remains unchanged.

## FAQ

**Why can't I save directly back to the original file?**

SuperRackTools saves changes to a new file to keep your original session as a recovery copy and avoid interfering with a project that may still be in use.

**Why can't I download just the EXE on Windows?**

Flutter desktop apps also depend on the Flutter runtime libraries, plugins, and the `data/` asset folder. Download and extract the full ZIP archive, then run the EXE inside it.

**What should I do if the app says the session is in use?**

Close the session in SuperRack first, make sure there are no associated `-wal`, `-shm`, or journal files in the same directory, and then open it again.

**macOS warns that the app cannot be verified and shows "Move to Trash" on first launch. What should I do?**

Because the macOS build is self-signed and not notarized by Apple, Gatekeeper blocks it on first launch:

1. Confirm that you downloaded the app from this project's [Releases page](../../releases/latest).
2. When the dialog says Apple could not verify the app and offers **Move to Trash**, click **Done** (do not move it to Trash).
3. Open **System Settings → Privacy & Security**, scroll down to the **Security** section, click **Open Anyway** next to SuperRackTools, and confirm with your password.

Alternatively, you can remove the quarantine attribute from Terminal before launching (adjust the path if you installed it elsewhere):

```bash
xattr -cr /Applications/SuperRackTools.app
```

**Windows shows "Windows protected your PC" or my browser blocks the download. What should I do?**

Because the Windows installer and portable build are not commercially code-signed, Windows SmartScreen or your browser may display a warning:

1. Confirm that you downloaded the file from this project's [Releases page](../../releases/latest).
2. **Browser download warning** (e.g., Edge or Chrome saying the file isn't commonly downloaded): open the downloads list, click the menu next to the file, and choose **Keep → Keep anyway**.
3. **SmartScreen prompt** ("Windows protected your PC"): click **More info**, then click **Run anyway**.
4. **UAC prompt**: running the MSI installer asks for administrator permission to install into `Program Files`. Once you have verified it came from the official Releases page, click **Yes** to continue.

## Documentation

- [Changelog](CHANGELOG.md)
- [GNU GPL-3.0 License](LICENSE)

## Legal Disclaimer

SuperRackTools is an independent, third-party open-source tool and is not affiliated with, sponsored by, authorized by, or endorsed by Waves Audio Ltd. Any references to "Waves", "SuperRack", and related names or logos belong to their respective owners and are used solely to indicate compatibility. Before modifying any session file with this tool, please keep your own backup of the original file and ensure your use complies with the license agreements of the software you use.
