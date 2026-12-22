{
  config,
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    # === Essential CLI Tools ===
    jq # JSON processor
    fzf # Fuzzy Finder
    file # Determine file type
    curl # Data transfer tool for URLs
    wget # Non-interactive file downloader
    dust # Disk usage analyzer (du alternative)
    tree # Display directory structure as a tree
    btop # Modern resource monitor (CPU, RAM, disk, network)
    gnupg # Encryption and signing tool
    socat # Swiss army knife for data relay between anything
    ffmpeg # Multimedia framework for encoding, decoding, and processing media
    img2pdf # Convert images to PDF without re-encoding
    dnsutils # To get cli tools like dig
    mediainfo # To get information on media
    moreutils # For things like vidir etc
    fastfetch # System information fetch tool
    lm_sensors # Read sensors data from Linux kernel
    doas-sudo-shim # For hardcoded script and only so nothing breaks when sudo is disabled

    # === Zip & Archive Tools ===
    gzip # GNU compression utility
    _7zz # 7z archive support
    unzip # Extract ZIP archives

    # === System Utilities ===
    bluetui # Bluetooth tui like nmtui
    imagemagick # Image manipulation tools (convert, mogrify, etc.)
    brightnessctl # Control screen backlight and LEDs

    # === For Fast Downloads ===
    aria2 # Multi-source, resumable download manager
  ];
  programs.nix-ld.enable = true;
  xdg.mime = {
    enable = true;
  };
  programs.nix-index = {
    enable = true;
    enableBashIntegration = true;
    enableFishIntegration = true;
    enableZshIntegration = false;
  };
}
