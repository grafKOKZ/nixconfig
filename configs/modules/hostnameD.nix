{ config, lib, pkgs, ... }:

{
  networking.hostName = "nix-desktop"; 
  boot.kernelPackages = pkgs.linuxPackages_latest;
  hardware.cpu.amd.updateMicrocode = true;
  powerManagement.cpuFreqGovernor = "performance";
  #virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ "klaas" ];
  services.printing.enable = true;

  users.groups.open-webui-pdf = {};

  users.users.klaas.extraGroups = [
    "open-webui-pdf"
  ];

  systemd.tmpfiles.rules = [
    "d /var/lib/open-webui-pdfs 2770 root open-webui-pdf - -"
  ];

  systemd.services.open-webui.serviceConfig.SupplementaryGroups =
  lib.mkAfter [ "open-webui-pdf" ];

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
}
