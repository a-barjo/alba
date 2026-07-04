package main

import (
	"fmt"
	"os"
	"path/filepath"
	"strconv"
	"strings"
)

func expandHome(path string) string {
	if strings.HasPrefix(path, "~") {
		home, _ := os.UserHomeDir()
		path = filepath.Join(home, path[1:])
	}
	return path
}

func hsvToHex(hsv string) (string, error) {
	parts := strings.Fields(hsv)
	if len(parts) != 3 {
		return "", fmt.Errorf("invalid HSV: %s", hsv)
	}

	hue, _ := strconv.Atoi(strings.TrimRight(parts[0], "°,"))
	saturation, _ := strconv.Atoi(strings.TrimRight(strings.TrimRight(parts[1], ","), "%"))
	value, _ := strconv.Atoi(strings.TrimRight(strings.TrimRight(parts[2], ","), "%"))

	sat := float64(saturation) / 100.0
	val := float64(value) / 100.0

	sector := hue / 60 % 6
	frac := float64(hue)/60 - float64(sector)

	p := val * (1 - sat)
	q := val * (1 - frac*sat)
	t := val * (1 - (1-frac)*sat)

	table := [6][3]float64{
		{val, t, p},
		{q, val, p},
		{p, val, t},
		{p, q, val},
		{t, p, val},
		{val, p, q},
	}

	return fmt.Sprintf("#%02X%02X%02X",
		int(table[sector][0]*255),
		int(table[sector][1]*255),
		int(table[sector][2]*255)), nil
}
