# Responsive Toolbar

Audit every navigation bar, toolbar, and header button group in the current file or project.
For each one found, check whether its button row uses a fixed horizontal layout that would clip
or overflow when the window or viewport narrows. If it does, fix it using the correct technique
for the UI framework in use:

- **WPF**: Replace `StackPanel Orientation="Horizontal"` with `WrapPanel`. Set `LastChildFill="False"`
  on the parent `DockPanel`. Keep `DockPanel.Dock="Right"` on the WrapPanel so buttons stay
  right-aligned when space allows. Add `2px` top/bottom margin to each button so rows have a
  breathing gap when wrapped.

- **HTML / CSS**: Replace any fixed single-row flex container with
  `display: flex; flex-wrap: wrap; gap: <token>;`. Do not set `white-space: nowrap` or a fixed
  height on the nav container.

- **React / Vue / Angular or other component frameworks**: Wrap the button group in a flex-wrap
  container. Never assume a fixed viewport width. Prefer utility classes (`flex-wrap`, `gap`)
  over inline styles.

- **MAUI / Avalonia / other XAML**: Use the equivalent of `WrapLayout` or a wrapping panel.
  Avoid `StackLayout Orientation="Horizontal"` without a wrapping fallback.

After making changes, briefly summarise what was found (fixed-layout count) and what was changed.
If nothing needs fixing, confirm that all toolbars are already responsive.
