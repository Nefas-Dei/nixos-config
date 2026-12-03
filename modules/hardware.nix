{ ... }:

{
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };
  hardware.bluetooth.enable = true;

  services.upower = {
    enable = true;
    usePercentageForPolicy = true;

    percentageLow = 20;
    percentageCritical = 10;
    percentageAction = 5;

    criticalPowerAction = "HybridSleep";
  };
}
