# Switcher3Way 0.7.2 Portable x64

Unofficial standalone build for Windows.

## Features

- English, Ukrainian and Russian keyboard layouts
- Original keyboard switching algorithms
- .NET 10 LTS
- Windows App SDK 2.7.0
- No separate .NET or Windows App Runtime installation
- No Microsoft Store required
- Manual updates only

## Installation

1. Download the portable ZIP from Releases.
2. Verify its SHA256 checksum.
3. Extract all files into a folder.
4. Run Switcher3way.exe.

Keep all extracted files together.

## Build from source

Install .NET SDK 10 and run:

    .\build-portable.ps1

Tested SDK version: 10.0.404.

## Release status

Experimental, unofficial and unsigned build.
Long-term stability and compatibility with other
computers have not been fully tested.
Only standalone deployment is supported by this branch.

Some NuGet dependencies use floating versions,
so future builds may resolve different packages.

## Українською

Неофіційна автономна версія Switcher3Way для Windows x64.

- Підтримка української, англійської та російської мов.
- Не потребує окремого встановлення .NET Runtime.
- Не потребує окремого Windows App Runtime.
- Не потребує Microsoft Store.
- Оновлення встановлюються вручну.

Для запуску розпакуйте весь ZIP-архів та запустіть
Switcher3way.exe.

Збірка експериментальна та не має цифрового підпису.

## Credits and license

Original project:
https://github.com/WhisKeySwitch/Switcher3way

Base source commit:
dd52b48ba929342ea09d4553032a3dbcee6017f9

Portable adaptation:
https://github.com/tcarenkoy-cpu/Switcher3way

Licensed under the original MIT License.
See LICENSE and applicable third-party notices.
