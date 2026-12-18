{
  pkgs,
  lib ? pkgs.lib,
}: let
  systemctl = "${pkgs.systemd}/bin/systemctl";
  systemdRun = "${pkgs.systemd}/bin/systemd-run";
  loginctl = "${pkgs.systemd}/bin/loginctl";
  playerctl = "${pkgs.playerctl}/bin/playerctl";
  pidof = "${pkgs.procps}/bin/pidof";
  wpctl = "${pkgs.wireplumber}/bin/wpctl";
  brightnessctl = lib.getExe pkgs.brightnessctl;

  # Raw backlight value hypridle dims the panel to before locking.
  dimLevel = "10";

  # Enumerate every output (sink) node at runtime: device topology varies
  # between machines, so the IDs are never hardcoded.
  sinks = ''
    ${wpctl} status | awk '/Sinks:/{f=1; next} /Sources:/{f=0} f' | sed -nE 's/^[^0-9]*([0-9]+)\..*/\1/p'
  '';
in {
  # Runs when the session locks: freeze wallpaper rotation, pause media and
  # mute every output.
  lockPrep = pkgs.writeShellScriptBin "session-lock-prep" ''
    set -euo pipefail

    ${systemctl} --user stop wpaperd

    ${playerctl} -a pause || true

    for id in $(${sinks}); do
      ${wpctl} set-mute "$id" 1
    done
  '';

  # Reverses lockPrep on unlock: resume wallpaper rotation, media and audio.
  unlockResume = pkgs.writeShellScriptBin "session-unlock-resume" ''
    set -euo pipefail

    ${systemctl} --user start wpaperd

    for id in $(${sinks}); do
      ${wpctl} set-mute "$id" 0
    done
  '';

  # Saves the current backlight level and dims to `dimLevel`. Skipped when
  # already dimmed: hypridle restarts on every resume, so its dim listener
  # can fire again before anything restored the panel, and saving then
  # would overwrite the real level with the dim one. Machines without a
  # backlight (`brightnessctl get` fails) are a no-op.
  dimBrightness = pkgs.writeShellScriptBin "dim-brightness" ''
    set -euo pipefail

    cur=$(${brightnessctl} get 2>/dev/null) || exit 0
    [ "$cur" -eq ${dimLevel} ] && exit 0

    ${brightnessctl} --save set ${dimLevel}
  '';

  # Undoes `dimBrightness`. Called wherever the display comes back -- the
  # idle listeners' on-resume, unlock, and after suspend -- since hypridle's
  # restart in `after_sleep_cmd` drops the listeners' pending on-resume, so
  # without this the panel stays dimmed after a resume. Only restores while
  # the panel is still at `dimLevel`, so it never undoes a brightness that
  # was changed by hand since.
  restoreBrightness = pkgs.writeShellScriptBin "restore-brightness" ''
    set -euo pipefail

    cur=$(${brightnessctl} get 2>/dev/null) || exit 0
    [ "$cur" -eq ${dimLevel} ] || exit 0

    ${brightnessctl} --restore
  '';

  # Reports (via exit status) whether the most recent resume-from-suspend was
  # triggered by one of the unattended RTC wake timers -- alarm-clock.timer
  # on nixfigs-public, scheduled-wake.timer on nixfigs-work -- rather than a
  # real user interaction (lid open, keypress). The idle daemons' resume
  # hooks use this to decide whether the display should be turned back on at
  # all: an unattended wake has nobody there to look at it, so forcing DPMS
  # on just leaves the screen lit until the next idle cycle catches up.
  wasScheduledWake = pkgs.writeShellScriptBin "was-scheduled-wake" ''
    set -euo pipefail

    now=$(date +%s)

    for unit in alarm-clock.timer scheduled-wake.timer; do
      last=$(${systemctl} show "$unit" -p LastTriggerUSec --value 2>/dev/null) || continue
      if [ -z "$last" ] || [ "$last" = "n/a" ]; then
        continue
      fi

      last_epoch=$(date -d "$last" +%s 2>/dev/null) || continue
      diff=$(( now - last_epoch ))

      # The resume hook runs within a second or two of wake, so a timer that
      # last fired in roughly that window is what woke the machine.
      if [ "$diff" -ge 0 ] && [ "$diff" -le 15 ]; then
        exit 0
      fi
    done

    exit 1
  '';

  # `before_sleep_cmd` runs synchronously while hypridle holds the sleep
  # delay-inhibitor, so actual suspend can't proceed until this returns --
  # but it previously just fired `loginctl lock-session` and returned
  # immediately, with both the lock request and hyprlock's own startup
  # happening asynchronously after that. That let suspend proceed before
  # hyprlock had even started, so on resume it raced ext-session-lock-v1's
  # own lock-frame timeout (misc:lockdead_screen_delay) instead of having a
  # lock surface ready, flashing Hyprland's "lockdead" screen
  # (hyprwm/hyprlock #991). Waiting here (bounded, so a hyprlock that never
  # starts can't block suspend forever) keeps the inhibitor held long enough
  # for it to actually be running first.
  lockAndWait = pkgs.writeShellScriptBin "session-lock-and-wait" ''
    set -euo pipefail

    ${loginctl} lock-session

    for _ in $(seq 1 30); do
      ${pidof} hyprlock >/dev/null 2>&1 && exit 0
      sleep 0.1
    done
  '';

  # hyprlock is launched as a plain child, so without this it inherits
  # whatever cgroup its launcher is running in -- hypridle.service, for
  # both `lock_cmd` (the dbus Lock listener) and the `after_sleep_cmd`
  # self-heal below. `after_sleep_cmd` also runs `systemctl --user restart
  # hypridle.service` on every resume (to give hypridle's own idle timers a
  # clean slate, hyprwm/hypridle #73/#178), and that service's default
  # KillMode=control-group sends its stop signal to every process sharing
  # its cgroup, not just its own main PID. A hyprlock that's still a child
  # of that cgroup is collateral damage on some fraction of those restarts
  # -- observed on FREYR-LINUX 2026-10-22: a live, already-locked hyprlock
  # vanished with no coredump and no crash log (SIGTERM, like SIGKILL,
  # produces neither), leaving the session ext-session-lock-v1 locked with
  # no client -- Hyprland's "lockscreen app died" screen -- until an
  # unrelated lock event happened to fire and relaunch it via
  # misc:allow_session_lock_restore. Running it in its own transient scope
  # takes it out of hypridle.service's cgroup entirely, so hypridle's own
  # restarts can never touch it.
  hyprlockLaunch = pkgs.writeShellScriptBin "hyprlock-launch" ''
    set -euo pipefail

    ${pidof} hyprlock >/dev/null 2>&1 && exit 0

    exec ${systemdRun} --user --scope --collect -- ${lib.getExe pkgs.hyprlock}
  '';
}
