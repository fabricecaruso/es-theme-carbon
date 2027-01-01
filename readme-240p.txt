Carbon 240p additions - revision 11
================================

Adds a dedicated 240p layout to Batocera's stock Carbon theme.
Based on fabricecaruso/es-theme-carbon commit
619342cb5992754c3a76a4baa0ffc434c7411013 (including Modern blue and updated upstream layouts).

INSTALLATION

Extract the complete es-theme-carbon-240p folder into:
  /userdata/themes/

Select es-theme-carbon-240p in EmulationStation's User Interface Settings.
In Theme Configuration, Screen layout appears after the primary
appearance options, with three choices:
  Automatic - activates at 320x240 (default).
  Standard  - uses the original Carbon layout at any resolution.
  240p      - forces the compact layout at the current resolution.

Existing Automatic and Enabled selections are retained; Enabled now
appears as 240p. This also applies to per-system layout selections.

Automatic keeps the original Carbon layouts outside 240p.
Changing the option does not change the display's video mode.
Restart EmulationStation after replacing an installed copy.

When upgrading from revisions 1-6, install the complete theme into a
clean folder. Merging folders leaves the old root SVGs behind; the
old copies are no longer used. If using the overlay on an earlier
revision, remove only these files from the theme root after updating:
  240p-help-*.svg, 240p-wifi.svg and 240p-menu.svg

For the smaller overlay ZIP, copy its contents into an unmodified copy of
the supplied Carbon version and replace the matching files. Keep the
directory structure. Installing the complete separate theme is simpler
when trying this revision for the first time.

WHAT IS ADDED

* Slightly smaller description text in the 240p metadata areas, with a
  longer initial pause and slower vertical scrolling. Game names,
  controls, menu text and normal-resolution metadata keep their sizes.
* Grid and Boxes honour Show Video in boxes. It defaults to No, as in
  stock Carbon. Icons, Tiles and Content honour Show Videos, which
  defaults to Yes. Carousel retains its static artwork presentation.
* Unselected game-list rows show Carbon's existing background. The
  selected row keeps its highlight. This removes dark seams between
  the row tiles without changing text size, spacing or scrolling.
* Compact layouts for Basic, Detailed, Video, Grid, Game Carousel, Boxes,
  Carousel, Tiles, Icons and Content.
* Layouts for every stock System View choice: Darkened, Horizontal,
  Legacy, Transparent, Simple, Vertical, Wheel, Text List, Grid and
  Grouped Grid.
* Readable headings and game names, scrolling for long names, a compact
  description/preview arrangement, and missing-artwork fallbacks.
* Classic round A/B/X/Y and PlayStation buttons: light faces with dark
  letters/symbols and transparent surrounding backgrounds. START/SELECT
  retain outline-only badges. Other profiles also have transparent backs.
  Random and Select retain their correct button labels with either
  confirm/back preference.
* All seven Help Icons choices remain available: Gray, Colorful,
  button position, Xbox, PlayStation, six-button and eight-button.
  Small symbols are drawn with heavier shapes for 240p. Coloured icons
  follow the selected palette, with dark hues lifted for legibility.
  Six-button diagrams use a larger bright active button and smaller,
  dimmer inactive dots, retaining their original 2x3 positions.
* 240p button SVGs live in art/buttons, Wi-Fi in art/icons, and the
  menu background in art/240p-menu-background.svg. All references use
  those paths; the root SVG copies are no longer needed.
* Higher contrast selection backgrounds in the lighter colour schemes,
  with the original hues and artwork retained.
* All nine colour schemes control the background tint, selections,
  menu accents and coloured help icons.
* Fixed-height card captions and a separate artwork area so manual grid
  sizes do not squeeze caption text. Long selected captions scroll.
* Filled, high-contrast D-pad direction icons for the 240p help row.
* Fixed-position system headings, clock and Wi-Fi during carousel
  transitions, including reversed and held navigation.
* Restored all original Background choices in every system view. Console
  photographs, controllers, random artwork and video remain visible;
  mini previews have a separate area. Legacy retains its carbon texture.
* Removed the added logo/count panels. Text outlines and logo shadows
  provide readability while leaving the background artwork visible.
* Removed the added black header and footer bands. The system name,
  clock, Wi-Fi and help row appear directly over the background artwork.
* The system help row fits Menu, Search, Random, Select and Choose in
  EmulationStation's normal order when Search is available. Only this
  row uses a slightly smaller font; game-list help sizes are unchanged.
* A clock at the upper left and network indicator at the upper right,
  respecting EmulationStation's clock/network visibility preferences.
* Compact menus and theme settings, including the manufacturer popup.
* All original system artwork, controllers, fonts and other assets are
  retained. System coverage is the coverage of the supplied Carbon ZIP.

Original templates are conditionally retained at other resolutions. The
new item templates are selected only while the 240p layout is active.
No EmulationStation executable or source changes are required.

Automatic grid size follows the compact layout for the selected view.
Manual grid sizes change the number of cards; the selected game's full
name remains available below the grid.

CHECKING ON YOUR DISPLAY

The included validation report records native frontend rendering checks.
Those use a virtual display and synthetic media. Please also check the
actual display at 320x240: overscan, text clarity, every System
View you use, long system/game names, theme settings, manufacturer popup,
and video previews. Different fonts, languages, frontend versions and
display overscan may affect the result.

CREDITS AND LICENSE

Carbon's original credits and license remain in readme.txt. These are
theme changes prepared for Redemp's 240p project; they do not imply
upstream endorsement. The 240p additions are distributed under the same
terms as Carbon. Logos and trademarks belong to their respective owners.
The original artwork has not been redrawn or replaced.

REVISION 11 UPSTREAM SYNC
Retains strict automatic 320x240 activation, the existing Screen layout
choices, compact typography, button artwork and metadata timing.
Includes upstream Modern blue, the revised system backgrounds, full
system information, grid templates and detailed-view improvements.
Earlier saved background names remain recognized. Video backgrounds use
a static artwork fallback when the selected system has no video media.
