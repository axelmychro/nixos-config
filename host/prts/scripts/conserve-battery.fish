function conserve_battery
    set fn conserve-battery
    set target_file /sys/bus/platform/drivers/ideapad_acpi/VPC2004:00/conservation_mode

    if not test -f "$target_file"
        echo 'Conservation mode file not found.'
        return 1
    end

    set conserve_state "(cat "$target_file")"

    if test "$conserve_state" -eq 0
        echo 1 | sudo tee "$target_file" >/dev/null
        printf '%s: was off and now active, battery charge to around eighty percent.\n' "$fn"
    else
        echo 0 | sudo tee "$target_file" >/dev/null
        printf '%s: was on and now inactive, battery charge to one hundred percent.\n' "$fn"
    end
end
