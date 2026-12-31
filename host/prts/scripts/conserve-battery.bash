function conserve-battery()
{
	fn=conserve-battery
	target_file=/sys/bus/platform/drivers/ideapad_acpi/VPC2004:00/conservation_mode

	if [ ! -f "$target_file" ]; then
		echo 'Conservation mode file not found.'
		return 1
	fi

	CONSERVE_STATE="$(cat "$target_file")"

	if [ "$CONSERVE_STATE" -eq 0 ]; then
		echo 1 | sudo tee "$target_file" >/dev/null
		printf '%s: was off and now active, battery charge to around eighty percent.\n' "$fn"
	else
		echo 0 | sudo tee "$target_file" >/dev/null
		printf '%s: was on and now inactive, battery charge to one hundred percent.\n' "$fn"
	fi

	return 0
}
