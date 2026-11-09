package main

import (
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"regexp"
	"runtime"
)

const METADATA_NAME = "metadata.json"

type metadataJson struct {
	Src         string `json:"src"`
	Destination string `json:"destination"`
}

func main() {
	_, scriptFilePath, _, ok := runtime.Caller(0)
	if !ok {
		panic("could not determine script location")
	}

	root := filepath.Dir(filepath.Dir(filepath.Dir(scriptFilePath)))

	paletteBytes, err := os.ReadFile(filepath.Join(root, "src", "palette.json"))
	if err != nil {
		panic(err)
	}

	var palette map[string]string
	if err := json.Unmarshal(paletteBytes, &palette); err != nil {
		panic(err)
	}

	templateDir := filepath.Join(root, "src", "template")

	applicationEntries, err := os.ReadDir(templateDir)
	if err != nil {
		panic(err)
	}

	for _, applicationEntry := range applicationEntries {
		if !applicationEntry.IsDir() {
			panic("unexpected file in templates directory")
		}

		applicationDir := filepath.Join(templateDir, applicationEntry.Name())
		metadateFile, err := os.ReadFile(filepath.Join(applicationDir, METADATA_NAME))
		if err != nil {
			panic(err)
		}

		var metadata metadataJson
		json.Unmarshal(metadateFile, &metadata)

		templateFile := filepath.Join(applicationDir, metadata.Src)
		templateBytes, err := os.ReadFile(templateFile)
		if err != nil {
			panic(err)
		}

		reSubstituteColour := regexp.MustCompile(`\{\{(\w+)\}\}`)
		parsedTemplate := reSubstituteColour.ReplaceAllStringFunc(string(templateBytes), func(s string) string {
			colourKey := reSubstituteColour.FindStringSubmatch(s)[1]
			colourValue, ok := palette[colourKey]
			if !ok {
				panic(fmt.Sprintf("invalid colour name [%s] in %s", colourKey, templateFile))
			}
			colourValueHex, err := hsvToHex(colourValue)
			if err != nil {
				panic(err)
			}
			return colourValueHex
		})

		distDir := filepath.Join(root, "dist", applicationEntry.Name())
		err = os.MkdirAll(distDir, 0755)
		if err != nil {
			panic(err)
		}

		var distFile string

		if metadata.Destination != "" {
			distFile = filepath.Join(distDir, filepath.Base(metadata.Destination))
		} else {
			distFile = filepath.Join(distDir, "alba"+filepath.Ext(metadata.Src))
		}

		err = os.WriteFile(distFile, []byte(parsedTemplate), 0644)
		if err != nil {
			panic(err)
		}
		fmt.Println("Successfully created dist file", distFile)

		if metadata.Destination != "" {
			destinationDir := expandHome(filepath.Dir(metadata.Destination))
			err = os.MkdirAll(destinationDir, 0755)
			if err != nil {
				panic(err)
			}

			destinationFile := expandHome(metadata.Destination)
			err = os.WriteFile(destinationFile, []byte(parsedTemplate), 0644)
			if err != nil {
				panic(err)
			}
			fmt.Println("\tSuccessfully synced with", destinationFile)
		}

	}
}
