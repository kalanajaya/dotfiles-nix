{pkgs, ...}: {
  home.packages = with pkgs; [
    # --- General Development Tools ---
    git
    gh
    wget
    curl
    gnumake
    unzip
    nvd # Nix version diff tool
    antigravity-ide
    fuse
    fuse3
    pkg-config
    tree-sitter

    # --- C / C++ ---
    gcc
    gdb
    clang-tools # clangd, clang-format
    llvmPackages.lldb
    llvmPackages.clang-tools

    # --- Rust & Web / Tauri ---
    cargo
    rustc
    rust-analyzer
    gobject-introspection
    nodejs
    pnpm
    typescript-language-server
    svelte-language-server
    vscode-langservers-extracted # HTML / CSS LSP
    emmet-ls

    # --- Python ---
    python3
    pyright
    black
    isort

    # --- Flutter & Android ---
    #flutter
    android-tools # adb, fastboot
    firebase-tools
    temurin-bin-25

    # --- Java ---
    jdt-language-server
    vscode-extensions.vscjava.vscode-java-debug
    vscode-extensions.vscjava.vscode-java-test

    # --- Nix & Lua ---
    nixd
    alejandra # Nix formatter
    stylua # Lua formatter
    lua-language-server
    markdownlint-cli

    # --- QML ---
    qt6.qtdeclarative

    # --- Database & Editor ---
    #dbeaver-bin
    neovim
  ];
}
