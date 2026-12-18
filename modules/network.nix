{ pkgs, ... }:

{
  networking.firewall.allowedTCPPorts = [
    3000
    4173
    4200
    5000
    5173
    8000
    8080
    8081
  ];

}
