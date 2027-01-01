# Carbon at 240p

Carbon now includes a compact layout for Batocera EmulationStation at **320×240**.

In **User Interface Settings → Theme Configuration → 240p**, choose:

- **Automatic** (default): use the compact layout at 320×240. Carbon's original layouts are preserved when 240p is inactive.
- **Standard**: use Carbon's original layout at any resolution.
- **240p**: use the compact layout at the current resolution.

This theme option does not change the display's video mode. On an HD screen, 240p scales the compact layout up, giving larger text and fewer items; Automatic keeps the normal Carbon layout. The forced layout and theme settings were also checked at 1920×1080. See [installation and layout details](../../readme-240p.txt).

Screen layout appears after the primary appearance settings, rather than at the top of Theme Configuration. Existing saved Automatic/Enabled preferences are retained; Enabled is now labelled 240p. Per-system overrides select the layout, but EmulationStation applies screen-level clock/network widgets globally. Mixing layouts per system can hide or duplicate a status widget; use a consistent global Screen layout for consistent status placement.

## Examples

These are native EmulationStation captures at **320×240**, enlarged exactly **2× with nearest-neighbour scaling** to keep the pixels visible. They were rendered on a virtual display, rather than photographed from a television or handheld. The demonstration entries use artwork already included with Carbon; no game ROMs are included. Help prompts can differ with the frontend build, controller mapping and enabled features.

### System carousel

The original console artwork remains visible, with a fixed system heading, clock, Wi-Fi indicator and compact help row.

![Carbon system carousel at 320×240](system-view-240p-2x.png)

### System grid

![Carbon system grid at 320×240](system-grid-240p-2x.png)

### Detailed game list

![Carbon detailed game list at 320×240](detailed-view-240p-2x.png)

### Theme configuration

![Carbon theme configuration with the Screen layout option](theme-settings-240p-2x.png)

![Automatic, Standard and 240p choices](screen-layout-choices-240p-2x.png)

## Coverage and validation

The compact profile covers all ten stock System View choices, all ten game-list views, all twelve Background choices, all eight colour schemes and all seven Help Icons profiles. The clock and network indicator respect EmulationStation's visibility settings. Long names scroll, and missing artwork has a fallback.

Unselected game-list rows show Carbon's existing background. Removing the individual inactive row fills eliminates the dark seams between names while keeping the text size, row spacing, scrolling and selection highlight unchanged.

**Tested by Redemp on Batocera v44 and v45.**

Revision 9 makes description text about **7% smaller**, with a half-second longer initial pause and about **36% slower vertical scrolling**, only in 240p. Game names, help text and normal-resolution metadata retain their sizes.

Grid and Boxes have **Show Video in boxes** disabled by default; both now honour the opt-in setting at 240p. Icons, Tiles and Content honour **Show Videos**, enabled by default. Carousel retains its static artwork presentation.

The update was checked in **54 native cases and 211 captures**, including five baseline reference cases. Checks cover description timing, video playback with default/on/off settings, stopping video when selecting an entry without it, artwork loading, normal HD layouts and forcing the compact layout at 1080p. The 720p and 1080p comparisons freeze animations identically in private fixtures; the shipped animations are unchanged.

Revision 8's row-background fix had **18 configurations and 108 captures** across the three list views, all eight colour schemes and five row counts.

The previous Revision 7 baseline had **38 configurations and 226 captures**, covering every help profile, every game-list view, Wi-Fi and the menu background. Earlier layout reviews also exercised system-view transitions and the background choices. Automated rendering uses EmulationStation on Xvfb with llvmpipe and synthetic test data.

The fork is synchronized with upstream Carbon commit `619342c`, including Modern blue, revised backgrounds, Full system information and updated grid/detailed templates. Static checks retain all 2,346 current upstream files and preserve their artwork bytes. Original XML semantics are retained when 240p is inactive. The runtime patch modifies 16 existing XML files and adds 33 files. Dedicated help SVGs are under `art/buttons/`, Wi-Fi is under `art/icons/`, and menu artwork is under `art/`. No EmulationStation source changes are required.

An additional deep review passed **64 native cases and 1,059 captures**: rapid and held navigation in every System View, missing/broken media and empty metadata in every game-list view, independent video toggles, manual 3×3 grids, automatic/manual activation boundaries, menus and status visibility. All 13 modified upstream XML files retained their original semantics outside 240p, all 124 literal asset references resolved, and the generator reproduced the published theme byte for byte. No further runtime changes were needed.

See the [validation summary](validation.json).

Revision 10 addresses the maintainer's settings review: Screen layout moves below the primary appearance options, with Automatic / Standard / 240p choices. The compact profile remains byte-for-byte identical to Revision 9. The update passed **44 native cases / 94 captures**, including first-run defaults, automatic detection, explicit choices at low and high resolutions, per-system overrides, all System Views, new artwork and comparison with the original upstream layout. Global layout comparisons are pixel-identical. Mixed per-system checks compare the view content separately from the frontend's global status strips. Temporal effects are frozen equally in private HD fixtures; shipped animations are unchanged.

Revision 11 resolves the upstream merge conflicts without changing compact font sizes, layout geometry, description timing or controller mappings. It supports the new Modern blue palette and preserves older saved Background names. Both video backgrounds retain playback and use ordinary image fallbacks when video media is absent. The update passed **76 native cases / 156 captures** across every game-list and System View, all canonical backgrounds and eight earlier saved names, first-run defaults, Full information, favorites, manual layout selection, activation boundaries, video playback and missing-video fallbacks. Seven controlled HD layout pairs are pixel-identical to the latest upstream. Comparison fixtures use identical private animation/scroll normalization and matched demonstration artwork; shipped animations are unchanged. Earlier revision counts above are historical.
