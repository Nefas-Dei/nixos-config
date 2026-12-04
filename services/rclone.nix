# { pkgs, ... }:
#
# {
#   programs.fuse.userAllowOther = true;
#
#   # Create mountpoint directories
#   systemd.tmpfiles.rules = [
#     "d /mnt/cloud 0755 root root -"
#     "d /mnt/cloud/GoogleDrive 0755 root root -"
#     "d /mnt/cloud/GoogleDrive-Shared 0755 root root -"
#   ];
#
#   # Google Drive & Shared Drives systemd mounts
#   systemd.mounts = [
#     {
#       description = "Google Drive via rclone";
#       wants = [ "network-online.target" ];
#       after = [ "network-online.target" ];
#
#       what = "drive:";
#       where = "/mnt/cloud/GoogleDrive";
#       type = "rclone";
#
#       options = "rw,nosuid,nodev,allow-other,default-permissions,args2env,uid=1000,gid=100,vfs-cache-mode=full,vfs-cache-max-size=5G,vfs-cache-max-age=24h,dir-cache-time=72h,buffer-size=32M,config=/home/idleshade/.config/rclone/rclone.conf,cache-dir=/home/idleshade/.cache/rclone";
#
#       mountConfig.TimeoutSec = 60;
#     }
#
#     {
#       description = "Google Drive Shared with Me via rclone";
#       wants = [ "network-online.target" ];
#       after = [ "network-online.target" ];
#
#       what = "drive:";
#       where = "/mnt/cloud/GoogleDrive-Shared";
#       type = "rclone";
#
#       options = "rw,nosuid,nodev,allow-other,default-permissions,args2env,uid=1000,gid=100,vfs-cache-mode=full,vfs-cache-max-size=5G,vfs-cache-max-age=24h,dir-cache-time=72h,buffer-size=32M,config=/home/idleshade/.config/rclone/rclone.conf,cache-dir=/home/idleshade/.cache/rclone,drive-shared-with-me=true";
#
#       mountConfig.TimeoutSec = 60;
#     }
#   ];
#
#   # On-demand automounts
#   systemd.automounts = [
#     {
#       description = "On-demand Google Drive automount";
#       where = "/mnt/cloud/GoogleDrive";
#       wantedBy = [ "multi-user.target" ];
#       automountConfig.TimeoutIdleSec = 600;
#     }
#
#     {
#       description = "On-demand Google Drive Shared with Me automount";
#       where = "/mnt/cloud/GoogleDrive-Shared";
#       wantedBy = [ "multi-user.target" ];
#       automountConfig.TimeoutIdleSec = 600;
#     }
#   ];
# }

{ pkgs, ... }:

{
  programs.fuse.userAllowOther = true;

  # Create mountpoint directories with user ownership
  systemd.tmpfiles.rules = [
    "d /mnt/cloud 0755 idleshade users -"
    "d /mnt/cloud/GoogleDrive 0755 idleshade users -"
    "d /mnt/cloud/GoogleDrive-Shared 0755 idleshade users -"
  ];

  # Google Drive and Shared with Me mounts
  systemd.user.services.rclone-gdrive = {
    description = "Google Drive via rclone";
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "default.target" ];

    serviceConfig = {
      Type = "notify";

      Environment = "PATH=/run/wrappers/bin:/run/current-system/sw/bin";

      ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p /mnt/cloud/GoogleDrive";

      ExecStart = ''
        ${pkgs.rclone}/bin/rclone mount drive: /mnt/cloud/GoogleDrive \
          --drive-export-formats docx,xlsx,pptx,svg \
          --vfs-cache-mode full \
          --vfs-cache-max-size 5G \
          --vfs-cache-max-age 24h \
          --dir-cache-time 72h \
          --buffer-size 32M
      '';

      ExecStop = "/run/wrappers/bin/fusermount3 -u /mnt/cloud/GoogleDrive";

      Restart = "on-failure";
      RestartSec = "5s";
    };
  };

  systemd.user.services.rclone-gdrive-shared = {
    description = "Google Drive Shared with Me via rclone";
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "default.target" ];

    serviceConfig = {
      Type = "notify";

      Environment = "PATH=/run/wrappers/bin:/run/current-system/sw/bin";

      ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p /mnt/cloud/GoogleDrive-Shared";

      ExecStart = ''
        ${pkgs.rclone}/bin/rclone mount drive: /mnt/cloud/GoogleDrive-Shared \
          --drive-shared-with-me \
          --drive-export-formats docx,xlsx,pptx,svg \
          --vfs-cache-mode full \
          --vfs-cache-max-size 5G \
          --vfs-cache-max-age 24h \
          --dir-cache-time 72h \
          --buffer-size 32M
      '';
      ExecStop = "/run/wrappers/bin/fusermount3 -u /mnt/cloud/GoogleDrive-Shared";

      Restart = "on-failure";
      RestartSec = "5s";
    };
  };
}
