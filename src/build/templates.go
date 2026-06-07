// Template rendering: walks the template tree, substitutes palette variables,
// and writes output files (with optional sync to a destination).
package main

import (
	"encoding/json"
	"os"
	"path/filepath"
	"strings"
)

type templateMeta struct {
	Destination string `json:"destination"`
}

func expandHome(path string) string {
	if strings.HasPrefix(path, "~/") {
		home, err := os.UserHomeDir()
		if err != nil {
			return path
		}
		return filepath.Join(home, path[2:])
	}
	return path
}

func stripTemplate(name string) string {
	if idx := strings.LastIndex(name, ".template"); idx >= 0 {
		return name[:idx] + name[idx+len(".template"):]
	}
	return name
}

func loadMetadata(templateDir string) map[string]string {
	entries, err := os.ReadDir(templateDir)
	if err != nil {
		return nil
	}

	meta := make(map[string]string)
	for _, entry := range entries {
		if !entry.IsDir() {
			continue
		}
		data, err := os.ReadFile(filepath.Join(templateDir, entry.Name(), "metadata.json"))
		if err != nil {
			continue
		}
		var m templateMeta
		if err := json.Unmarshal(data, &m); err != nil || m.Destination == "" {
			continue
		}
		meta[entry.Name()] = m.Destination
	}
	return meta
}
