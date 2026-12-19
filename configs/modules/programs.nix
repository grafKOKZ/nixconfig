{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    libnotify
    htop
    kitty
    kid3
    libheif
    rustc
    audacity
    libreoffice
    vlc
    pinta
    pcmanfm
    spotify
    discord
  ];
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    jetbrains-mono
    nerd-fonts.iosevka
    dejavu_fonts
  ];
  programs.firefox.enable = true;
  programs.localsend.enable = true;
}
