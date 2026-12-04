{
  lib,
  pkgs,
  ...
}:

{
  # Finder pegs a CPU core whenever Nix writes to /nix. Once it has followed
  # a symlink into the store, fseventsd keeps that directory in sync and
  # closing the window does not stop it.
  #
  # The undocumented `/nix/.fseventsd/ignore` marker makes fseventsd drop the
  # volume. `no_log` is checked first and does not stop live events, so if
  # that file exists `ignore` never applies and the script removes it.
  # fseventsd reads the marker when the volume is mounted: reboot once after
  # this file first appears. Remounting /nix from activation would race the
  # store being switched.
  #
  # Tip from @sandydoo:
  # https://sandydoo.me/writing/2026-12-finder-on-macos-is-slowing-down-your-nix-builds/
  # https://x.com/i/status/2128956251107471700
  config = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    system.activationScripts.postActivation.text = lib.mkAfter ''
      # @sandydoo: https://sandydoo.me/writing/2026-12-finder-on-macos-is-slowing-down-your-nix-builds/
      fsevents_dir=/nix/.fseventsd
      fsevents_ignore="$fsevents_dir/ignore"
      fsevents_no_log="$fsevents_dir/no_log"
      fsevents_changed=0

      if [[ ! -f "$fsevents_ignore" || -e "$fsevents_no_log" ]]; then
        fsevents_changed=1
      fi

      mkdir -p -- "$fsevents_dir"
      rm -f -- "$fsevents_no_log"
      touch -- "$fsevents_ignore"
      chown root:wheel -- "$fsevents_dir" "$fsevents_ignore"
      chmod 755 -- "$fsevents_dir"
      chmod 644 -- "$fsevents_ignore"

      if [[ "$fsevents_changed" -eq 1 ]]; then
        printf >&2 'note: wrote %s so fseventsd ignores /nix. Reboot once for it to take effect.\n' \
          "$fsevents_ignore"
      fi
    '';
  };
}
