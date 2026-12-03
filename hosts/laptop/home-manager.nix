{pkgs, ...}: {
  home.packages = [pkgs.powertop];

  wayland.windowManager.hyprland.extraConfig = ''
    hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("${pkgs.brightnessctl}/bin/brightnessctl set +10%"), { locked = true, repeating = true })
    hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("${pkgs.brightnessctl}/bin/brightnessctl set 10%-"), { locked = true, repeating = true })
    hl.gesture({
      fingers = 3,
      direction = "horizontal",
      action = "workspace",
    })
  '';

  programs.nushell.shellAliases = {
    governer = "cpupower frequency-info";
    power = "sudo tlp ac";
    powersave = "sudo tlp bat";
    charge = "sudo tlp chargeonce BAT0";
    charge_full = "sudo tlp setcharge 0 100 BAT0";
  };
}
