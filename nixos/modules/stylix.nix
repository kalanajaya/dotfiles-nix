{
  pkgs,
  lib,
  config,
  ...
}: {
  stylix.enable = true;
  stylix.autoEnable = true;

  # 1. Provide a mandatory image (Stylix will still use this for lockscreens/SDDM)
  stylix.image = ./Wall/1.jpg;

  # 2. Prevent Stylix from trying to set the wallpaper on your desktop
  # (This stops it from conflicting with swww)
  #stylix.targets.hyprpaper.enable = false;

  # Inject target overrides directly into Home Manager from here
  home-manager.sharedModules = [
    {
      stylix.targets.ghostty.enable = false;
      stylix.targets.btop.enable = true;
      stylix.targets.dunst.enable = false;
    }
  ];

  stylix.targets.qt.platform = lib.mkForce "qtct";

  # Modern Dark Theme Palette (Pick your favorite below)
  # 1. Catppuccin Mocha (Rich, vibrant dark pastel)
  stylix.base16Scheme = "${pkgs.base16-schemes}/share/themes/outrun-dark.yaml";

  # 2. Tokyo Night Storm (Uncomment this if you prefer a deeper, cool-toned dark blue/grey)
  # stylix.base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyo-night-storm.yaml";

  /*
  ./result/share/themes/0x96f.yaml
  ./result/share/themes/3024.yaml
  ./result/share/themes/apathy.yaml
  ./result/share/themes/apprentice.yaml
  ./result/share/themes/ascendancy.yaml
  ./result/share/themes/ashes.yaml
  ./result/share/themes/atelier-cave-light.yaml
  ./result/share/themes/atelier-cave.yaml
  ./result/share/themes/atelier-dune-light.yaml
  ./result/share/themes/atelier-dune.yaml
  ./result/share/themes/atelier-estuary-light.yaml
  ./result/share/themes/atelier-estuary.yaml
  ./result/share/themes/atelier-forest-light.yaml
  ./result/share/themes/atelier-forest.yaml
  ./result/share/themes/atelier-heath-light.yaml
  ./result/share/themes/atelier-heath.yaml
  ./result/share/themes/atelier-lakeside-light.yaml
  ./result/share/themes/atelier-lakeside.yaml
  ./result/share/themes/atelier-plateau-light.yaml
  ./result/share/themes/atelier-plateau.yaml
  ./result/share/themes/atelier-savanna-light.yaml
  ./result/share/themes/atelier-savanna.yaml
  ./result/share/themes/atelier-seaside-light.yaml
  ./result/share/themes/atelier-seaside.yaml
  ./result/share/themes/atelier-sulphurpool-light.yaml
  ./result/share/themes/atelier-sulphurpool.yaml
  ./result/share/themes/atlas.yaml
  ./result/share/themes/ayu-dark.yaml
  ./result/share/themes/ayu-light.yaml
  ./result/share/themes/ayu-mirage.yaml
  ./result/share/themes/aztec.yaml
  ./result/share/themes/bespin.yaml
  ./result/share/themes/black-metal-bathory.yaml
  ./result/share/themes/black-metal-burzum.yaml
  ./result/share/themes/black-metal-dark-funeral.yaml
  ./result/share/themes/black-metal-gorgoroth.yaml
  ./result/share/themes/black-metal-immortal.yaml
  ./result/share/themes/black-metal-khold.yaml
  ./result/share/themes/black-metal-marduk.yaml
  ./result/share/themes/black-metal-mayhem.yaml
  ./result/share/themes/black-metal-nile.yaml
  ./result/share/themes/black-metal-venom.yaml
  ./result/share/themes/black-metal.yaml
  ./result/share/themes/blueforest.yaml
  ./result/share/themes/blueish.yaml
  ./result/share/themes/brewer.yaml
  ./result/share/themes/bright.yaml
  ./result/share/themes/brogrammer.yaml
  ./result/share/themes/brushtrees-dark.yaml
  ./result/share/themes/brushtrees.yaml
  ./result/share/themes/caroline.yaml
  ./result/share/themes/catppuccin-frappe.yaml
  ./result/share/themes/catppuccin-latte.yaml
  ./result/share/themes/catppuccin-macchiato.yaml
  ./result/share/themes/catppuccin-mocha.yaml
  ./result/share/themes/chalk.yaml
  ./result/share/themes/charcoal-dark.yaml
  ./result/share/themes/charcoal-light.yaml
  ./result/share/themes/chicago-day.yaml
  ./result/share/themes/chicago-night.yaml
  ./result/share/themes/chinoiserie-midnight.yaml
  ./result/share/themes/chinoiserie-morandi.yaml
  ./result/share/themes/chinoiserie-night.yaml
  ./result/share/themes/chinoiserie.yaml
  ./result/share/themes/circus.yaml
  ./result/share/themes/classic-dark.yaml
  ./result/share/themes/classic-light.yaml
  ./result/share/themes/codeschool.yaml
  ./result/share/themes/colors.yaml
  ./result/share/themes/cupcake.yaml
  ./result/share/themes/cupertino.yaml
  ./result/share/themes/danqing-light.yaml
  ./result/share/themes/danqing.yaml
  ./result/share/themes/da-one-black.yaml
  ./result/share/themes/da-one-gray.yaml
  ./result/share/themes/da-one-ocean.yaml
  ./result/share/themes/da-one-paper.yaml
  ./result/share/themes/da-one-sea.yaml
  ./result/share/themes/da-one-white.yaml
  ./result/share/themes/darcula.yaml
  ./result/share/themes/darkmoss.yaml
  ./result/share/themes/darktooth.yaml
  ./result/share/themes/darkviolet.yaml
  ./result/share/themes/decaf.yaml
  ./result/share/themes/deep-oceanic-next.yaml
  ./result/share/themes/default-dark.yaml
  ./result/share/themes/default-light.yaml
  ./result/share/themes/digital-rain.yaml
  ./result/share/themes/dirtysea.yaml
  ./result/share/themes/dracula.yaml
  ./result/share/themes/edge-dark.yaml
  ./result/share/themes/edge-light.yaml
  ./result/share/themes/eighties.yaml
  ./result/share/themes/eldritch.yaml
  ./result/share/themes/embers-light.yaml
  ./result/share/themes/embers.yaml
  ./result/share/themes/emil.yaml
  ./result/share/themes/equilibrium-dark.yaml
  ./result/share/themes/equilibrium-gray-dark.yaml
  ./result/share/themes/equilibrium-gray-light.yaml
  ./result/share/themes/equilibrium-light.yaml
  ./result/share/themes/eris.yaml
  ./result/share/themes/espresso.yaml
  ./result/share/themes/eva-dim.yaml
  ./result/share/themes/eva.yaml
  ./result/share/themes/evenok-dark.yaml
  ./result/share/themes/everforest-dark-hard.yaml
  ./result/share/themes/everforest-dark-medium.yaml
  ./result/share/themes/everforest-dark-soft.yaml
  ./result/share/themes/everforest.yaml
  ./result/share/themes/flat.yaml
  ./result/share/themes/flexoki-dark.yaml
  ./result/share/themes/flexoki-light.yaml
  ./result/share/themes/framer.yaml
  ./result/share/themes/fruit-soda.yaml
  ./result/share/themes/gigavolt.yaml
  ./result/share/themes/github-dark.yaml
  ./result/share/themes/github.yaml
  ./result/share/themes/google-dark.yaml
  ./result/share/themes/google-light.yaml
  ./result/share/themes/gotham.yaml
  ./result/share/themes/grayscale-dark.yaml
  ./result/share/themes/grayscale-light.yaml
  ./result/share/themes/greenscreen.yaml
  ./result/share/themes/gruber.yaml
  ./result/share/themes/gruvbox-dark-hard.yaml
  ./result/share/themes/gruvbox-dark-medium.yaml
  ./result/share/themes/gruvbox-dark-pale.yaml
  ./result/share/themes/gruvbox-dark-soft.yaml
  ./result/share/themes/gruvbox-dark.yaml
  ./result/share/themes/gruvbox-light-hard.yaml
  ./result/share/themes/gruvbox-light-medium.yaml
  ./result/share/themes/gruvbox-light-soft.yaml
  ./result/share/themes/gruvbox-light.yaml
  ./result/share/themes/gruvbox-material-dark-hard.yaml
  ./result/share/themes/gruvbox-material-dark-medium.yaml
  ./result/share/themes/gruvbox-material-dark-soft.yaml
  ./result/share/themes/gruvbox-material-light-hard.yaml
  ./result/share/themes/gruvbox-material-light-medium.yaml
  ./result/share/themes/gruvbox-material-light-soft.yaml
  ./result/share/themes/hardcore.yaml
  ./result/share/themes/hardhacker.yaml
  ./result/share/themes/harmonic16-dark.yaml
  ./result/share/themes/harmonic16-light.yaml
  ./result/share/themes/heetch-light.yaml
  ./result/share/themes/heetch.yaml
  ./result/share/themes/helios.yaml
  ./result/share/themes/hopscotch.yaml
  ./result/share/themes/horizon-dark.yaml
  ./result/share/themes/horizon-light.yaml
  ./result/share/themes/horizon-terminal-dark.yaml
  ./result/share/themes/horizon-terminal-light.yaml
  ./result/share/themes/humanoid-dark.yaml
  ./result/share/themes/humanoid-light.yaml
  ./result/share/themes/ia-dark.yaml
  ./result/share/themes/ia-light.yaml
  ./result/share/themes/icy.yaml
  ./result/share/themes/irblack.yaml
  ./result/share/themes/isotope.yaml
  ./result/share/themes/jabuti.yaml
  ./result/share/themes/kanagawa-dragon.yaml
  ./result/share/themes/kanagawa.yaml
  ./result/share/themes/katy.yaml
  ./result/share/themes/kimber.yaml
  ./result/share/themes/lime.yaml
  ./result/share/themes/linux-vt.yaml
  ./result/share/themes/macintosh.yaml
  ./result/share/themes/marrakesh.yaml
  ./result/share/themes/material-darker.yaml
  ./result/share/themes/material-lighter.yaml
  ./result/share/themes/material-palenight.yaml
  ./result/share/themes/material-vivid.yaml
  ./result/share/themes/material.yaml
  ./result/share/themes/materia.yaml
  ./result/share/themes/measured-dark.yaml
  ./result/share/themes/measured-light.yaml
  ./result/share/themes/mellow-purple.yaml
  ./result/share/themes/mexico-light.yaml
  ./result/share/themes/mocha.yaml
  ./result/share/themes/monokai.yaml
  ./result/share/themes/moonlight.yaml
  ./result/share/themes/mountain.yaml
  ./result/share/themes/nebula.yaml
  ./result/share/themes/nord-light.yaml
  ./result/share/themes/nord.yaml
  ./result/share/themes/nova.yaml
  ./result/share/themes/oceanicnext.yaml
  ./result/share/themes/ocean.yaml
  ./result/share/themes/onedark-dark.yaml
  ./result/share/themes/onedark.yaml
  ./result/share/themes/one-light.yaml
  ./result/share/themes/outrun-dark.yaml
  ./result/share/themes/oxocarbon-dark.yaml
  ./result/share/themes/oxocarbon-light.yaml
  ./result/share/themes/pandora.yaml
  ./result/share/themes/papercolor-dark.yaml
  ./result/share/themes/papercolor-light.yaml
  ./result/share/themes/paraiso.yaml
  ./result/share/themes/pasque.yaml
  ./result/share/themes/penumbra-dark-contrast-plus-plus.yaml
  ./result/share/themes/penumbra-dark-contrast-plus.yaml
  ./result/share/themes/penumbra-dark.yaml
  ./result/share/themes/penumbra-light-contrast-plus-plus.yaml
  ./result/share/themes/penumbra-light-contrast-plus.yaml
  ./result/share/themes/penumbra-light.yaml
  ./result/share/themes/phd.yaml
  ./result/share/themes/pico.yaml
  ./result/share/themes/pinky.yaml
  ./result/share/themes/pop.yaml
  ./result/share/themes/porple.yaml
  ./result/share/themes/precious-dark-eleven.yaml
  ./result/share/themes/precious-dark-fifteen.yaml
  ./result/share/themes/precious-light-warm.yaml
  ./result/share/themes/precious-light-white.yaml
  ./result/share/themes/primer-dark-dimmed.yaml
  ./result/share/themes/primer-dark.yaml
  ./result/share/themes/primer-light.yaml
  ./result/share/themes/purpledream.yaml
  ./result/share/themes/qualia.yaml
  ./result/share/themes/railscasts.yaml
  ./result/share/themes/rebecca.yaml
  ./result/share/themes/rose-pine-dawn.yaml
  ./result/share/themes/rose-pine-moon.yaml
  ./result/share/themes/rose-pine.yaml
  ./result/share/themes/saga.yaml
  ./result/share/themes/sagelight.yaml
  ./result/share/themes/sakura.yaml
  ./result/share/themes/sandcastle.yaml
  ./result/share/themes/selenized-black.yaml
  ./result/share/themes/selenized-dark.yaml
  ./result/share/themes/selenized-light.yaml
  ./result/share/themes/selenized-white.yaml
  ./result/share/themes/seti.yaml
  ./result/share/themes/shadesmear-dark.yaml
  ./result/share/themes/shadesmear-light.yaml
  ./result/share/themes/shades-of-purple.yaml
  ./result/share/themes/shapeshifter.yaml
  ./result/share/themes/silk-dark.yaml
  ./result/share/themes/silk-light.yaml
  ./result/share/themes/snazzy.yaml
  ./result/share/themes/soft-server.yaml
  ./result/share/themes/solarflare-light.yaml
  ./result/share/themes/solarflare.yaml
  ./result/share/themes/solarized-dark.yaml
  ./result/share/themes/solarized-light.yaml
  ./result/share/themes/spaceduck.yaml
  ./result/share/themes/spacemacs.yaml
  ./result/share/themes/sparky.yaml
  ./result/share/themes/standardized-dark.yaml
  ./result/share/themes/standardized-light.yaml
  ./result/share/themes/stella.yaml
  ./result/share/themes/still-alive.yaml
  ./result/share/themes/summercamp.yaml
  ./result/share/themes/summerfruit-dark.yaml
  ./result/share/themes/summerfruit-light.yaml
  ./result/share/themes/synth-midnight-dark.yaml
  ./result/share/themes/synth-midnight-light.yaml
  ./result/share/themes/tango.yaml
  ./result/share/themes/tarot.yaml
  ./result/share/themes/tender.yaml
  ./result/share/themes/terracotta-dark.yaml
  ./result/share/themes/terracotta.yaml
  ./result/share/themes/tokyo-city-dark.yaml
  ./result/share/themes/tokyo-city-light.yaml
  ./result/share/themes/tokyo-city-terminal-dark.yaml
  ./result/share/themes/tokyo-city-terminal-light.yaml
  ./result/share/themes/tokyodark-terminal.yaml
  ./result/share/themes/tokyodark.yaml
  ./result/share/themes/tokyo-night-dark.yaml
  ./result/share/themes/tokyo-night-light.yaml
  ./result/share/themes/tokyo-night-moon.yaml
  ./result/share/themes/tokyo-night-storm.yaml
  ./result/share/themes/tokyo-night-terminal-dark.yaml
  ./result/share/themes/tokyo-night-terminal-light.yaml
  ./result/share/themes/tokyo-night-terminal-storm.yaml
  ./result/share/themes/tomorrow-night-eighties.yaml
  ./result/share/themes/tomorrow-night.yaml
  ./result/share/themes/tomorrow.yaml
  ./result/share/themes/tube.yaml
  ./result/share/themes/twilight.yaml
  ./result/share/themes/unikitty-dark.yaml
  ./result/share/themes/unikitty-light.yaml
  ./result/share/themes/unikitty-reversible.yaml
  ./result/share/themes/uwunicorn.yaml
  ./result/share/themes/valua.yaml
  ./result/share/themes/vesper.yaml
  ./result/share/themes/vice.yaml
  ./result/share/themes/vulcan.yaml
  ./result/share/themes/windows-10-light.yaml
  ./result/share/themes/windows-10.yaml
  ./result/share/themes/windows-95-light.yaml
  ./result/share/themes/windows-95.yaml
  ./result/share/themes/windows-highcontrast-light.yaml
  ./result/share/themes/windows-highcontrast.yaml
  ./result/share/themes/windows-nt-light.yaml
  ./result/share/themes/windows-nt.yaml
  ./result/share/themes/woodland.yaml
  ./result/share/themes/xcode-dusk.yaml
  ./result/share/themes/yesterday-bright.yaml
  ./result/share/themes/yesterday-night.yaml
  ./result/share/themes/yesterday.yaml
  ./result/share/themes/zenbones.yaml
  ./result/share/themes/zenburn.yaml
  */

  # Sleek, matching dark cursor
  stylix.cursor = {
    package = pkgs.rose-pine-cursor;
    name = "BreezeX-RosePine-Linux"; # Swapped "Dawn" to "RosePine" to match a dark theme
    size = 20;
  };

  stylix.polarity = "dark";

  # Professional font configuration
  stylix.fonts = {
    sansSerif = {
      package = pkgs.inter;
      name = "Inter";
    };
    monospace = {
      package = pkgs.nerd-fonts.jetbrains-mono;
      name = "JetBrainsMono Nerd Font";
    };

    # Crisp font sizing for high-res modern layouts
    sizes = {
      applications = 10;
      desktop = 10;
      popups = 10;
      terminal = 11;
    };
  };
}
