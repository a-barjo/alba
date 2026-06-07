package main

import (
	"encoding/json"
	"flag"
	"fmt"
	"os"
	"path/filepath"
	"runtime"
	"strings"
)

func main() {
	genLangs := flag.Bool("generate-lang-samples", false, "generate language sample pages (slow, requires nvim)")
	flag.Parse()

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
		if d.IsDir() {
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

		if !strings.Contains(d.Name(), ".template") {
			data, err := os.ReadFile(path)
			if err != nil {
				return err
			}
			if err := os.MkdirAll(filepath.Dir(outputPath), 0755); err != nil {
				return err
			}
			return os.WriteFile(outputPath, data, 0644)
		}

		template, err := os.ReadFile(path)
		if err != nil {
			return err
		}

		output := string(template)
		for key, value := range palette {
			output = strings.ReplaceAll(output, "{{"+key+"}}", value)
		}

		if strings.Contains(path, "index.template.html") {
			output = strings.ReplaceAll(output, "{{LANG_LIST}}", generateLangList(root))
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

	if *genLangs {
		if err := generateLangSamples(root); err != nil {
			panic(fmt.Sprintf("Language samples generation failed: %v", err))
		}
	}
}
