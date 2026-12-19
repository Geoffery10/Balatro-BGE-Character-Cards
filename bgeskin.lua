--- BGE Character Cards - deck skins for Balatro
--- Requires Steamodded (https://github.com/Steamodded/smods). Mod metadata is in
--- mod.json, so this file carries no legacy `--- STEAMODDED HEADER` block.
---
--- Atlas geometry (both sheets are identical layouts):
---   1x: 71 x 95 per cell, 923 x 380 total  -> 13 columns x 4 rows
---   2x: 142 x 190 per cell, 1846 x 760 total
---   13 columns, in rank order:
---     2 3 4 5 6 7 8 9 10 Jack Queen King Ace
---   4 rows, in Balatro's own card-atlas suit order:
---     row 0 Hearts, row 1 Clubs, row 2 Diamonds, row 3 Spades
---
--- `pos_style = 'deck'` samples the sprite position of the vanilla playing card,
--- so the sheet has to stay in that row/column order. If the art is ever
--- re-ordered, replace pos_style with an explicit table instead of a string
--- (see SMODS.DeckSkin in the Steamodded docs).

local atlas_key = 'bge_atlas'
local atlas_lc = 'bge_lc.png' -- low-contrast sheet, in assets/1x and assets/2x
local atlas_hc = 'bge_hc.png' -- high-contrast sheet, in assets/1x and assets/2x

local suits = { 'Hearts', 'Clubs', 'Diamonds', 'Spades' } -- which suits to replace
local face_ranks = { 'Jack', 'Queen', 'King', 'Ace' }     -- which ranks to replace
local full_ranks = { '2', '3', '4', '5', '6', '7', '8', '9', '10', 'Jack', 'Queen', 'King', 'Ace' }
local ranks = face_ranks -- set to full_ranks to use the whole 52-card sheet
local preview_ranks = { 'Ace', 'King', 'Queen', 'Jack' }

local description = 'BGE Characters'

--- Atlases. Keys are kept identical to the 1.0.0 release ('bge_atlas_lc' /
--- 'bge_atlas_hc') and the objects are unprefixed on purpose, so an existing
--- Customise Deck selection keeps resolving after updating.
for _, atlas in ipairs({
    { key = atlas_key .. '_lc', path = atlas_lc },
    { key = atlas_key .. '_hc', path = atlas_hc },
}) do
    SMODS.Atlas {
        key = atlas.key,
        px = 71,
        py = 95,
        path = atlas.path,
        prefix_config = { key = false },
    }
end

--- One palette per contrast level. `hc_default = true` makes ranks this skin
--- does not replace fall back to the high-contrast vanilla art.
local function build_palettes()
    return {
        {
            key = 'lc',
            ranks = ranks,
            display_ranks = preview_ranks,
            atlas = atlas_key .. '_lc',
            pos_style = 'deck',
        },
        {
            key = 'hc',
            ranks = ranks,
            display_ranks = preview_ranks,
            atlas = atlas_key .. '_hc',
            pos_style = 'deck',
            hc_default = true,
        },
    }
end

for _, suit in ipairs(suits) do
    SMODS.DeckSkin {
        key = suit:lower() .. '_skin',
        suit = suit,
        palettes = build_palettes(),
        loc_txt = { ['en-us'] = description },
    }
end
