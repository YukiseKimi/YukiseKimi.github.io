import Foundation
import Ignite

/// A navbar button that flips between Ignite's built-in light and dark themes.
///
/// Ignite already follows the system appearance and remembers a manual choice
/// in localStorage (applied in <head>, so there is no flash on load). This just
/// switches to whichever theme is not currently showing.
func themeToggle() -> some InlineElement {
    Button(Image(systemName: "circle-half", description: "Toggle light/dark theme"))
        .onClick {
            // Backtick strings: Ignite escapes ' and " when writing onclick attributes.
            CustomAction(
                "igniteSwitchTheme(document.documentElement.getAttribute(`data-bs-theme`) === `dark` ? `light` : `dark`);"
            )
        }
}
