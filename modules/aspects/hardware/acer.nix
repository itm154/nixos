{ den, ... }: {
  den.aspects.acer = {
    nixos =
      { pkgs, ... }:
      let
        healthmode = pkgs.writeShellApplication {
          name = "healthmode";
          runtimeInputs = with pkgs; [ coreutils ];
          text = ''
            SYSFS_PATH="/sys/bus/wmi/drivers/acer-wmi-battery/health_mode"

            if [ ! -e "$SYSFS_PATH" ]; then
              echo "Error: acer-wmi-battery driver is not loaded or health_mode sysfs node not found." >&2
              exit 1
            fi

            case "''${1:-}" in
              enable)
                if [ "$(id -u)" -ne 0 ]; then
                  exec sudo "$0" "$@"
                fi
                echo 1 > "$SYSFS_PATH"
                echo "Battery health mode enabled (80% charge limit)."
                ;;
              disable)
                if [ "$(id -u)" -ne 0 ]; then
                  exec sudo "$0" "$@"
                fi
                echo 0 > "$SYSFS_PATH"
                echo "Battery health mode disabled."
                ;;
              status)
                val=$(cat "$SYSFS_PATH" 2>/dev/null)
                if [ "$val" = "1" ]; then
                  echo "Health mode: enabled (80% limit)"
                elif [ "$val" = "0" ]; then
                  echo "Health mode: disabled"
                else
                  echo "Health mode status: $val"
                fi
                ;;
              *)
                echo "Usage: healthmode {enable|disable|status}" >&2
                exit 1
                ;;
            esac
          '';
        };
      in
      {
        boot.kernelModules = [ "acer-wmi-battery" ];
        environment.systemPackages = [ healthmode ];
      };
  };
}
