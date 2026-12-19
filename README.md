# Balatro-BGE-Character-Cards

Sakura and friends as your deck.

![](./Resources/Previews/Playing_Cards.gif)

Replaces the **Jack, Queen, King and Ace** of all four suits with BGE character
art, in both low- and high-contrast versions.

# Hearts
![](./Resources/Previews/hearts.jpg)

# Diamonds
![](./Resources/Previews/diamonds.jpg)

# Spades
![](./Resources/Previews/spades.jpg)

# Clubs
![](./Resources/Previews/clubs.jpg)

## Requirements

| Component | Version |
|---|---|
| Balatro | 1.0.1o (current) |
| [Steamodded](https://github.com/Steamodded/smods) | 26.1002.0 or newer |
| [Lovely](https://github.com/ethangreen-dev/lovely-injector) | 0.10.0 or newer |

Balatro has not changed since 1.0.1o (Feb 2025); the thing that moves is
Steamodded. This release targets the 26.x line.

## Install

The mod is a folder. Download or clone it so the files sit **one level inside**
`Mods`:

```
Mods/
└── Balatro-BGE-Character-Cards/
    ├── bgeskin.lua
    ├── mod.json
    └── assets/
        ├── 1x/
        └── 2x/
```

`Mods/bgeskin.lua` directly in the `Mods` root will not load. `Resources/` is
preview art and Photoshop sources only, nothing there is read at runtime.

Where `Mods` lives depends on how Balatro is running:

| Platform | Mods folder |
|---|---|
| Windows (native) | `%AppData%\Balatro\Mods` |
| Linux / Steam Deck via Proton | `<library>/steamapps/compatdata/2379780/pfx/drive_c/users/steamuser/AppData/Roaming/Balatro/Mods` |

On Proton the folder goes in the **save prefix**, not next to `Balatro.exe`.

### Using it

In game: `MODS` -> the mod appears under the deck customisation screen ->
pick a suit -> `BGE Characters` -> `Low contrast` / `High contrast`.

Only the four face ranks are replaced by default. The atlases hold all 52
cards, so `ranks = full_ranks` in `bgeskin.lua` skins the whole deck.

## Repo layout

| Path | Purpose |
|---|---|
| `bgeskin.lua` | the mod itself (atlases + one deck skin per suit) |
| `mod.json` | Steamodded metadata |
| `assets/1x`, `assets/2x` | card sheets, 71x95 and 142x190 per cell, 13 columns x 4 rows |
| `Resources/` | previews and `.psd` sources, not loaded by the game |

Atlas rows follow Balatro's own card-atlas suit order (Hearts, Clubs, Diamonds,
Spades) because the skins use `pos_style = 'deck'`, which samples the vanilla
card's sprite position.

## Changelog

### 1.1.0

- Metadata moved to `mod.json` (`id` and object keys unchanged, so an existing
  Customise Deck selection still resolves).
- Deck skins converted from the legacy `ranks` + `lc_atlas` format to the
  current `palettes` API. No more "old DeckSkin formatting" warning, and the
  contrast options are labelled by Steamodded instead of "Default".
- `Assets/` renamed to `assets/`. Steamodded builds before 26.829.0 look up
  `assets/1x/...` case-sensitively, so on Linux and SteamOS the atlases were
  never found and the mod failed to load.
- Added the in-game preview rank order (Ace, King, Queen, Jack).
