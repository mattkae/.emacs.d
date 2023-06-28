# Emacs Configuration file
My emacs configuration file. This configuration only works with Emacs version 28.

## Keybinds
### General
- Copy: `M-w`
- Cut: `C-w`
- Paste: `C-y`
- Jump to symbol: `M-.`
- Jump back from symbol: `M-,`
- Open project: `C-c p o`
- Find file in project: `C-c p p`
- Grep in project: `C-c p f`
- Refactor : `F2`
- Move line up/down: `M-<UP/DOWN>`
- Find references: `M-?`
- Kill buffer: `C-x k`
- Toggle tree: `C-c ;`

## Fonts
- I make use of `monaco` and `iosevka`.

## Org mode
- The configuration assumes that you have an `~/OrgRoam` folder and an `~/OrgRoam/daily` folder at the root of your home directory.

## Per-language Features

### JavaScript/TypeScript
Must have installed the Typescript language server: https://github.com/typescript-language-server/typescript-language-server

### Python
```
sudo pip install python-lsp-server
```

### Go
Make sure you have installed `gopls`! On arch, this is:
```sh
sudo pacman -S gopls
```

### Text
`hunspell` is used to provide spell check on `.txt` files. Make sure to have install the hunspell package for your language. In my instance, I had to do:
```sh
sudo pacman -S hunspell hunspell-en_us
```
