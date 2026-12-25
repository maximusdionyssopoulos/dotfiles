# Rex Settings Snapshot

Captured from macOS `UserDefaults` (`com.superlogical.rex`) on 2026-12-24.

> **Note:** As of now, Rex's `init.lua` (`rex.set`) only supports Program Resume rules (`resume.*`). General Mac app settings are stored in `com.superlogical.rex` (and can also be toggled via `client.setting.*` actions in a `rex do` script).

## Current `com.superlogical.rex` Preferences

| Category | Setting | Key | Value |
| --- | --- | --- | --- |
| **Appearance** | Color scheme | `Workspace.appearance` | `"dark"` |
| | Interface style | `Workspace.interfaceStyle` | `"system"` |
| | App icon | `Workspace.appIcon` | `"spook"` |
| | Use system appearance when inactive | `Workspace.usesStandardInactiveWindowPaneStyles` | `true` |
| | Inactive pane fade mode | `Workspace.inactivePaneFadeMode` | `"both"` |
| **Toolbar & Tabs** | Tab style | `Workspace.tabStyle` | `"horizontal"` |
| | Tab bar edge | `Workspace.tabBarEdge` | `"bottom"` |
| | Use color for tab icons | `Workspace.tabIconTintMode` | `"off"` |
| | Shell icon theme | `Workspace.shellIconTheme` | `"default"` |
| | Sidebar collapsed | `Workspace.sidebarCollapsed` | `false` |
| | Activity grouping | `Workspace.activityGrouping` | `"priority"` |
| **Themes** | Dark theme | `Workspace.darkThemeID` | `"whitby-bay"` |
| | Light theme | `Workspace.lightThemeID` | `"lavender-postcard"` |
| | Use extended light theme palette | `Workspace.lightUsesExtendedThemePalette` | `true` |
| **Terminal** | Terminal font | `Workspace.terminalFontName` | `"Menlo"` |
| | Font size | `Workspace.terminalFontPointSize` | `20` |
| | Improve text contrast | `Workspace.terminalImproveTextContrast` | `false` |
| | Force theme palette for text | `Workspace.terminalUseThemePalette` | `false` |
| | Cursor force style | `Workspace.terminalCursorStyleForced` | `false` |
| **Integrations** | Let agents name sessions | `rex.agents.names-sessions` | `false` |
| **Developer** | Developer Mode | `rex.developer-mode-enabled` | `true` |
| | New quick switcher (experimental) | `Workspace.experiments.usesNewQuickSwitcher` | `true` |
| **Server & Updates** | Server run mode | `rex.server.run-mode` | `"bundled"` |
| | Automatic server restart | `rex.server.automatic-restart-enabled` | `true` |
| | Block plugin reload | `rex.server.block-plugin-reload-enabled` | `false` |
| | Sparkle auto update | `SUAutomaticallyUpdate` | `true` |
| | Sparkle auto check | `SUEnableAutomaticChecks` | `true` |
| | Sparkle check interval (seconds) | `SUScheduledCheckInterval` | `86400` |

### Custom Themes Stored in UserDefaults

`Workspace.customThemes` currently also contains two imported themes (neither active):
- `melange-dark` (dark)
- `melange-light` (light)

## Ready-to-Paste `nix-darwin` Snippet

```nix
system.defaults.CustomUserPreferences."com.superlogical.rex" = {
  # Appearance
  "Workspace.appearance" = "dark";
  "Workspace.interfaceStyle" = "system";
  "Workspace.appIcon" = "spook";
  "Workspace.usesStandardInactiveWindowPaneStyles" = true;
  "Workspace.inactivePaneFadeMode" = "both";

  # Toolbar & Tabs
  "Workspace.tabStyle" = "horizontal";
  "Workspace.tabBarEdge" = "bottom";
  "Workspace.tabIconTintMode" = "off";
  "Workspace.shellIconTheme" = "default";
  "Workspace.sidebarCollapsed" = false;
  "Workspace.activityGrouping" = "priority";

  # Themes
  "Workspace.darkThemeID" = "whitby-bay";
  "Workspace.lightThemeID" = "lavender-postcard";
  "Workspace.lightUsesExtendedThemePalette" = true;

  # Terminal
  "Workspace.terminalFontName" = "Menlo";
  "Workspace.terminalFontPointSize" = 20.0;
  "Workspace.terminalImproveTextContrast" = false;
  "Workspace.terminalUseThemePalette" = false;
  "Workspace.terminalCursorStyleForced" = false;

  # Integrations & Developer
  "rex.agents.names-sessions" = false;
  "rex.developer-mode-enabled" = true;
  "Workspace.experiments.usesNewQuickSwitcher" = true;

  # Server & Updates
  "rex.server.run-mode" = "bundled";
  "rex.server.automatic-restart-enabled" = true;
  "rex.server.block-plugin-reload-enabled" = false;
  "SUAutomaticallyUpdate" = true;
  "SUEnableAutomaticChecks" = true;
  "SUScheduledCheckInterval" = 86400;
};
```
