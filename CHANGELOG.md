# Changelog

## Unreleased

### Removed

- The POSIX shell from the build: `build-x64-fpc.sh` is replaced by `build.cmd`, which needs only
  Free Pascal (2026-12-22). The DLL it builds is byte-identical.
- The Delphi build and other leftovers nothing builds with any more: `bld.bat`,
  `DCC32.CFG`/`DCC64.CFG`, `VisComp.dproj`, the old `fpc.cfg`, `VisCompA.rc` (the resource of the
  ANSI Far 1.x/2 plugin) and the Delphi-only `lib/MixLib/BD5` and `BDXE` includes (2026-12-22).

## 1.19 (2026-12-22, joye-ramone)

The first version after Max Rusov's 1.18. Commit ids are this repository's; the ids in brackets are the
same commits before they were moved here from a fork of
[MaxRusov/far-plugins](https://github.com/MaxRusov/far-plugins).

### Added

- Compare file contents and subfolders in archives and other plugins' panels (2026-12-15,
  38184da [e42b9df]). VisualCompare opens the plugin's panel itself, the way Find File does, and
  extracts the files to `%TEMP%\VisComp-<pid>-<n>`, which it deletes afterwards. New option
  "Archives, up to (M)": largest file to extract, 10 MB by default, 0 = any size. "Recursive" also
  goes into archives and disk images. Tested with ArcLite (zip, 7z) and Observer (ISO, MSI).
- Merging in the text window (2026-12-19, 964e026 [d9a2b7f]): Alt-Right/Alt-Left copy the current
  change to the other file, Ctrl-Z undoes, Ctrl-S saves after asking, `*` in the title marks unsaved
  changes. Each file keeps its encoding and line endings. Binary files can't be merged.
- Copying in the folder list (same commit): Alt-Right/Alt-Left/F5 copy the marked or current files
  and folders to the other side, after a prompt. Nothing is deleted; links to folders are skipped.
- Before a file is replaced, its old version is kept next to it as `name.bak1`, `name.bak2`, ...
  (the highest number is the newest); if that copy can't be made, the file is not replaced. The
  file mask `*.*|*.bak*` hides these in the comparison. Merging and copying are blocked, both ways,
  when a side is an archive or another plugin's panel.
- Build for Far 3 x64 with Free Pascal 3.2.2, no Delphi needed: `build-x64-fpc.sh`
  (2026-12-14, fcd702b [0feba51]).

### Fixed

- Ctrl+PgDn (go to the file in the other panel) failed in Far 3 with "Error parsing macro": it
  posted the bare macro text `Tab`, which Far 3's Lua macros reject. It now posts `Keys("Tab")` (2026-12-14, fcd702b [0feba51]).
- Text comparison (2026-12-15, d088db3 [ed7b951]):
  - UTF-8 without a BOM is recognized. It was read in the ANSI code page, and with "ignore case"
    some different Russian letters counted as equal.
  - "Compare as text": files that differ were reported as the same when a zero byte was only in
    the second file.
  - "Compare as text" compares the bytes first, so identical files are several times faster.
  - Very long lines (minified files, hundreds of KB) no longer take a long time: past a search
    limit, the rest of the line is shown as different.
  - Files of 512 MB and more are always compared as bytes.

### Removed

- The Windows ARM64 build (`build-arm64.sh`, `README-ARM64.md`) and the ARM64 code paths in the
  plugin and in `lib/` (2026-12-22). Only Far 3 x64 is built; the x64 DLL is byte-identical.

### Repository

- GitHub Actions builds the x64 DLL on every push and publishes a release for a version tag
  (2026-12-22).
- 2026-12: moved out of a far-plugins fork into this repository. The history of the `VisualCompare`
  folder is kept; the shared units it needs (MixLib, FarLib, FarAPI) were copied into `lib/`, and
  the build scripts point there. Removed the scripts that only worked inside far-plugins
  (`bldver.bat`, `LngMake.bat` with `Lang.templ`/`Lang.inc`); `bld.bat` no longer needs
  far-plugins' `_bld.bat`.

## Windows ARM64 port (Sim-md, 2026-11-07)

From [Sim-md/far-plugins](https://github.com/Sim-md/far-plugins), branch `visualcompare-arm64`
(02f43b2 [7f050be], plus Sim-md's MixLib changes 06834a2, included in `lib/`):

- Build for Far 3 on Windows ARM64 with Free Pascal: `build-arm64.sh`, `README-ARM64.md`.
- The callback that deletes folder contents (`LocDeleteItem` in `VisCompOpers.pas`) now returns
  True; its Boolean result was undefined before, which could stop a folder delete early.

## Versions by Max Rusov

From `Doc/History.txt` (in Russian) and the repository history. The dates are when a version first
appears in the repository (code.google.com SVN, later GitHub), not release dates.

### 1.18 (2018-02-18)

- Extended inter-plugin API, needed by the GitShell plugin.

### 1.17 (2015-05-09)

- Bug fixes.

### 1.16 (2013-02-10)

- Needs Far 3 build 2927 or later.

### 1.14 (2012-03-31)

- Needs Far 3 build 2572 or later. (`History.txt` has no 1.15; the build number 15 appears in the
  repository on 2012-11-09.)

### 1.0.13 (2012-02-26)

- Bug fixes.

### 1.0.12 (2012-02-26)

- Text comparison can show line breaks and, optionally, take them into account.
- Files can be compared as text, with all text comparison options (ignore whitespace, case, CRLF).
  Only for files up to MaxTextSize (10 MB by default, configurable) without zero bytes.
- Unpaired files on the left and right can be hidden separately (Ctrl+[ / Ctrl+]).
- Faster comparison within lines.

### 1.0.11 (2012-02-05)

- Bug fixes.

### 1.0.10 (between 2011-10-31 and 2012-02-05)

- Version for Far 3.

### 0.9.9 (2011-09-27)

- Configurable color of the comparison window (dialog color by default).
- All dialogs have GUIDs.

### 0.9.8 (2010-10-06)

- Text comparison has a full cursor: selecting blocks with the keyboard and mouse, copying to the
  clipboard.
- The text comparison window's title shows the current encoding.
- Optional horizontal split of the text comparison window (F9).
- Bug fixes.

### 0.9.7 (2010-08-15)

- Comparison of plugin panels, with limits: subfolders are not compared, and file contents only
  for plugin panels with real files.
- Option "Auto-scroll to the first difference".
- A small options dialog; the tab size can be set.
- Bug fixes.

### 0.9.6 (2010-07-25)

- Faster comparison of large texts.
- Highlighting of changes within a line.
- The current lines are shown at the bottom of the comparison window.
- Bug fixes.

### 0.9.5 (2010-06-28)

- Comparison with the local SVN base: give `SVN:` as one of the folders, for example
  `VC: SVN: .` on the command line.

### 0.9.4 (2010-06-15)

- Support for a large console buffer; needs Far 2 build 1573 or later.
- Exported function for other plugins:
  `function CompareFiles(AFileName1, AFileName2 :PWideChar; AOptions :DWORD) :Integer; stdcall;`
  (`AOptions` is reserved and must be 0).
- Bug fixes.

### 0.9.3 (between 2010-03-21 and 2010-06-15)

- Color settings.

### 0.9.2 (between 2010-03-21 and 2010-06-15)

- Code page switching in text comparison (F8): ANSI, OEM, UTF-16LE and UTF-8.

### 0.9.1 (2010-03-21)

- Built-in visual comparison of text files.
- Command line prefix `VC:`.
- Changes to the menu and keyboard commands.
- A small help file.

### First version (2009-10-04)

- Folder comparison for Far 2, added to Max Rusov's far-plugins repository (no text comparison yet).
