{ ... }:
{
  flake.modules.darwin.rex = {
    homebrew.casks = [ "rex-app" ];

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
  };

  flake.modules.hjem.rex = {
    xdg.config.files."rex/init.lua".text = ''
      rex.bind("cmd+shift+l", "client.appearance.switch_mode", { mode = "toggle" })
      rex.bind("cmd+shift+f", "pane.zoom")
    '';
  };
}
