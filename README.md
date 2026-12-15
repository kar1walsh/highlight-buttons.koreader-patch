# Highlight Buttons (KOReader userpatch)

Choose which buttons appear in KOReader's highlight popup (the menu shown after you long-press or select text). Includes buttons added by plugins, such as X-Ray or Goodreads.

Current version: 1.0.0

## Install
1. Copy `2-choose-highlight-buttons.lua` into the `koreader/patches/` folder on your device (create `patches` if it doesn't exist).
2. Fully restart KOReader.
3. In a book, open the top menu, then **gear > Taps and gestures > Long-press on text > Popup buttons**.
4. Untick the buttons you don't want. Changes apply the next time the popup opens.

## Notes
- It only hides buttons; it doesn't reorder them.
- If you untick everything, all buttons are shown rather than an empty popup.
- Settings are stored in `settings.reader.lua` under `highlight_popup_hidden_buttons`.
- To undo: delete the patch file and restart KOReader.

## Compatibility
Tested on a Kindle Paperwhite 4 running KOReader 2026.07.01 with the Zen UI plugin installed.

## Licence
MIT
