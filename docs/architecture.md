# Project Nocturne - System Architecture & Workflow

## Core Philosophy
The Git repository (`~/Projects/Project-Nocturne`) is the **absolute source of truth**. 
No configuration file should ever be edited directly in `~/.config` without first being updated in this repository.

## Directory Layout
* `hypr/`     - Hyprland window manager configurations and scripts.
* `waybar/`   - Status bar layout, style, and module scripts.
* `kitty/`    - Terminal emulator configuration.
* `rofi/`     - Application launcher and menu themes.
* `sddm/`     - Display manager themes and configuration.
* `scripts/`  - Global utility and automation scripts.
* `assets/`   - Logos, fonts, and miscellaneous visual assets.
* `wallpapers/`- Curated system wallpapers.
* `docs/`     - System documentation, setup guides, and this architecture file.

## Configuration Deployment Strategy
To avoid a tangled web of bidirectional symlinks that caused maintenance issues in past setups, we use a deliberate deployment approach during early development:

1. **Edit:** All changes are made strictly inside `~/Projects/Project-Nocturne/`.
2. **Deploy:** Configurations are explicitly copied into `~/.config/` for testing (e.g., via a simple deployment script or manual copy when major milestones are reached).
3. **Version Control:** Changes are committed and pushed to GitHub regularly.

Symlinks will only be considered later if explicitly required, and they will be documented here if implemented.
