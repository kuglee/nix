{ ... }:

{
  fileSystems."/mnt/nas" = {
    device = "//Synology.local/NAS";
    fsType = "cifs";
    options = [
      # User name and password, not in git
      # Not in git. On a new machine, create it with
      #   sudoedit /etc/nas-credentials
      #   sudo chmod 600 /etc/nas-credentials
      # and these two lines:
      #   username=...
      #   password=...
      "credentials=/etc/nas-credentials"

      # Files belong to you instead of root
      "uid=kuglee"
      "gid=users"

      # Mount on first access, unmount after 10 idle minutes
      "noauto"
      "x-systemd.automount"
      "x-systemd.idle-timeout=600"

      # Give up quickly if the NAS is unreachable
      "x-systemd.mount-timeout=10s"
    ];
  };
}
