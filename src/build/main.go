package main

import (
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"runtime"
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

func main() {
	_, filename, _, ok := runtime.Caller(0)
	if !ok {
		panic("could not determine source location")
	}
	root := filepath.Dir(filepath.Dir(filepath.Dir(filename)))

	paletteBytes, err := os.ReadFile(filepath.Join(root, "src", "palette.json"))
	if err != nil {
		panic(err)
	}

	var palette map[string]string
	if err := json.Unmarshal(paletteBytes, &palette); err != nil {
		panic(err)
	}

	templateDir := filepath.Join(root, "src", "template")
	meta := loadMetadata(templateDir)

	err = filepath.WalkDir(templateDir, func(path string, d os.DirEntry, err error) error {
		if err != nil {
			return err
		}
		if d.IsDir() || !strings.Contains(d.Name(), ".template") {
			return nil
		}

		relPath, err := filepath.Rel(templateDir, path)
		if err != nil {
			return err
		}

		dir := filepath.Dir(relPath)
		base := stripTemplate(d.Name())
		outputName := filepath.Join(dir, base)
		outputPath := filepath.Join(root, "dist", outputName)

		template, err := os.ReadFile(path)
		if err != nil {
			return err
		}

		output := string(template)
		for key, value := range palette {
			output = strings.ReplaceAll(output, "{{"+key+"}}", value)
		}

		if err := os.MkdirAll(filepath.Dir(outputPath), 0755); err != nil {
			return err
		}

		if err := os.WriteFile(outputPath, []byte(output), 0644); err != nil {
			return err
		}

		fmt.Println("Generated", outputPath)

		if dest, ok := meta[dir]; ok {
			destPath := filepath.Join(expandHome(dest), base)
			if err := os.MkdirAll(filepath.Dir(destPath), 0755); err != nil {
				return err
			}
			if err := os.WriteFile(destPath, []byte(output), 0644); err != nil {
				return err
			}
			fmt.Println("\tSynced to", destPath)
		}

		return nil
	})
	if err != nil {
		panic(err)
	}
}
