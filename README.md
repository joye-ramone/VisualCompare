# VisualCompare

VisualCompare is a [Far Manager](https://www.farmanager.com/) 3 plugin that compares folders and
text files side by side and highlights the differences.

![Folder comparison](Image/Sample1.png)
![Text comparison](Image/Sample2.png)

- Folder comparison in a two-column list: by size, time and contents, recursive, with file masks.
  Works with plugin panels too, including archives (ArcLite, Observer), whose files are extracted
  to a temporary folder to compare them.
- Text comparison with highlighting inside lines, code page switching (F8), options to ignore
  whitespace, case and line endings, and a horizontal split (F9).
- Merging: in the text window, Alt-Right/Alt-Left copy the current change to the other file
  (Ctrl-Z undoes, Ctrl-S saves); in the folder list, Alt-Right/Alt-Left/F5 copy files and folders
  to the other side. Replaced files keep their old version as `name.bak1`, `name.bak2`, ...
- Command line prefix `VC:`, for example `VC: folder1 folder2` or `VC: file1 file2`.
- An exported `CompareFiles` function for other plugins (see `VisCompAPI.pas`).

The help file (F1 in the plugin, `Doc/VisComp.hlf`) and the messages come in English and Russian.

## Origin

VisualCompare was written by **Max Rusov** (2009-2018) as part of his
[far-plugins](https://github.com/MaxRusov/far-plugins) collection (first on
code.google.com/p/far-plugins). His last version is 1.18 (2018-02-18); the plugin has not been
updated by its author since.

This repository is a maintained continuation by [joye-ramone](https://github.com/joye-ramone).
It keeps the history of the `VisualCompare` folder of
[MaxRusov/far-plugins](https://github.com/MaxRusov/far-plugins), followed by Sim-md's Windows ARM64
port ([Sim-md/far-plugins](https://github.com/Sim-md/far-plugins), branch `visualcompare-arm64`)
and the changes made here. See [CHANGELOG.md](CHANGELOG.md) for Max Rusov's versions and for the
changes since.

## Building

The plugin is written in Object Pascal. Everything it compiles from is in this repository: its own
units at the top level, and Max Rusov's shared units in [`lib/`](lib) (MixLib, FarLib, and FarAPI,
the Pascal translation of Far's plugin API), copied from
[MaxRusov/far-plugins](https://github.com/MaxRusov/far-plugins) with Sim-md's changes (minus his
ARM64 code: only Far 3 x64 is built here).

### Far 3 x64 with Free Pascal (tested)

Needs [Free Pascal](https://www.freepascal.org/) 3.2.2 for Windows with the x86_64-win64 cross
compiler (`winget install FreePascal.FreePascalCompiler` installs it to `C:\FPC\3.2.2`) and a POSIX
shell such as Git Bash.

```sh
sh build-x64-fpc.sh            # output in Bin3x64/VisComp
sh build-x64-fpc.sh some/dir   # or another folder
```

Set `FPCDIR` if Free Pascal is somewhere else than `C:\FPC\3.2.2`. The script compiles the
resources with the `windres` that comes with Free Pascal and copies the `.lng`, `.hlf`, `History.txt`
and `file_id.diz` files next to `VisComp.dll`.

### On GitHub

[`.github/workflows/build.yml`](.github/workflows/build.yml) runs the same script on every push:
it installs Free Pascal 3.2.2 (the official installer, its SHA-256 checked, cached between runs) and
packs `VisualCompare.<version>.x64.zip`. A tag `v<version>` publishes it as a release: the version
is `1.` + `Build` in `Build.h` (the tag must match), and the release notes are that version's
section of [CHANGELOG.md](CHANGELOG.md). To release: set `Build` in `Build.h`, rename
"Unreleased" in the changelog to the version, commit, then tag and push the tag.

### Delphi

`bld.bat` (`bld.bat` for 32-bit, `bld.bat 64` for 64-bit), `DCC32.CFG`/`DCC64.CFG` and
`VisComp.dproj` are Max Rusov's original Delphi build, with the paths changed to `lib/`. Not
tested since the move: there is no Delphi here.

## Installing

Copy `VisComp.dll` and the files next to it (`VisCompEng.lng`, `VisCompRus.lng`, `VisComp.hlf`)
into a folder under Far's `Plugins` folder, for example `Plugins\VisualCompare`, and restart Far.
The `.lng` files must come from the same build as the DLL: messages are found by their position.

`Doc3/Compare.lua` is an optional Far 3 macro (copy it to `Macros\scripts`): in the panels,
Ctrl+Minus compares the selected file with the one selected in the other panel, or two selected
files, and otherwise opens the plugin's menu. (`Doc3/Compare.fmlua` is the same macro in an older
format that current Far no longer loads.)

## License

The source header of `VisComp.dpr` states **WTFPL**, and this repository keeps that license; Max
Rusov's repository itself has no license file. The original copyright notices in the files are kept.
Some files in `lib/` carry their own notices (Far Group's BSD license in FarAPI, Borland/Microsoft
headers in `lib/MixLib/Win`); see [LICENSE](LICENSE).
