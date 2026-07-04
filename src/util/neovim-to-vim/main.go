package main

import (
	"bufio"
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"regexp"
	"runtime"
	"strings"
)

type metadataJson struct {
	Src         string `json:"src"`
	Destination string `json:"destination"`
}

func main() {
	_, scriptFilePath, _, ok := runtime.Caller(0)
	if !ok {
		panic("could not determine script location")
	}

	neovimAppDir := filepath.Join(filepath.Dir(filepath.Dir(filepath.Dir(scriptFilePath))), "template", "neovim")
	outputPath := filepath.Join(filepath.Dir(neovimAppDir), "vim", "template.vim")

	neovimMetadataFile, err := os.ReadFile(filepath.Join(neovimAppDir, "metadata.json"))
	if err != nil {
		panic(err)
	}

	var neovimMetadata metadataJson
	json.Unmarshal(neovimMetadataFile, &neovimMetadata)

	neovimThemeFile, err := os.Open(filepath.Join(neovimAppDir, neovimMetadata.Src))
	if err != nil {
		panic(err)
	}
	defer neovimThemeFile.Close()

	var vimTheme strings.Builder

	reCmd := regexp.MustCompile(`vim\.cmd\.(\w+)\(\s*["'](\w+)["']\s*\)`)
	reDeclaration := regexp.MustCompile(`vim\.g\.(\w+)\s*=\s*(.+)`)
	reComment := regexp.MustCompile(`--\s*(.*)`)
	reSetHl := regexp.MustCompile(`vim\.api\.nvim_set_hl\(\s*0\s*,\s*["'](.+)["']\s*,\s*{(.+)}\s*\)`)
	reInnerTable := regexp.MustCompile(`([^\s]+)\s*=\s*([^\s,]+)\s*,?`)
	reString := regexp.MustCompile(`["'](.+)["']`)
	reVariable := regexp.MustCompile(`vim\.g\.(\w+)`)
	reTransparent := regexp.MustCompile(`vim\.g\.AlbaTransparent`)

	globalVars := make(map[string]string)

	scanner := bufio.NewScanner(neovimThemeFile)
	for scanner.Scan() {
		line := scanner.Text()
		stringToWrite := line

		if len(strings.TrimSpace(line)) == 0 {
			goto writeToTheme
		}

		if match := reCmd.FindStringSubmatch(line); len(match) > 0 {
			stringToWrite = fmt.Sprintf("%s %s", match[1], match[2])
		} else if match := reDeclaration.FindStringSubmatch(line); len(match) > 0 {
			var value string
			if stringMatch := reString.FindStringSubmatch(match[2]); len(stringMatch) > 0 {
				value = fmt.Sprintf("\"%s\"", stringMatch[1])
				globalVars[match[1]] = stringMatch[1]
			} else if variableMatch := reVariable.FindStringSubmatch(match[2]); len(variableMatch) > 0 {
				value = fmt.Sprintf("g:%s", variableMatch[1])
				globalVars[match[1]] = globalVars[variableMatch[1]]
			}
			stringToWrite = fmt.Sprintf("let g:%s = %s", match[1], value)
		} else if match := reComment.FindStringSubmatch(line); len(match) > 0 {
			stringToWrite = fmt.Sprintf("\" %s", match[1])
		} else if reTransparent.MatchString(line) {
			stringToWrite = "if exists(\"g:AlbaTransparent\") && g:AlbaTransparent\n\thighlight Normal guifg={{ALBA_HAZE}} guibg=none\nelse\n\thighlight Normal guifg={{ALBA_HAZE}} guibg={{ALBA_BLACK}}\nendif"
		} else if match := reSetHl.FindStringSubmatch(line); len(match) > 0 {
			highlightGroup := match[1]
			if highlightGroup[0] == '@' {
				continue
			}
			stringToWrite = fmt.Sprintf("highlight %s", highlightGroup)
			for _, innerMatch := range reInnerTable.FindAllStringSubmatch(match[2], -1) {
				stringToWrite += " "
				key := innerMatch[1]
				value := innerMatch[2]
				if variableMatch := reVariable.FindStringSubmatch(value); len(variableMatch) > 0 {
					value = globalVars[variableMatch[1]]
				}
				if stringMatch := reString.FindStringSubmatch(value); len(stringMatch) > 0 {
					value = stringMatch[1]
				}
				switch key {
				case "fg":
					stringToWrite += fmt.Sprintf("guifg=%s", value)
				case "bg":
					stringToWrite += fmt.Sprintf("guibg=%s", value)
				case "bold", "italic", "underline", "undercurl":
					stringToWrite += fmt.Sprintf("gui=%s", key)
				case "sp":
					stringToWrite += fmt.Sprintf("guisp=%s", value)
				case "link":
					if stringMatch := reString.FindStringSubmatch(value); len(stringMatch) > 0 {
						value = stringMatch[1]
					}
					stringToWrite = fmt.Sprintf("highlight link %s %s", highlightGroup, value)
				default:
					stringToWrite += fmt.Sprintf("%s=%s", key, value)
				}
			}
			if highlightGroup == "TabLineFill" {
				stringToWrite += " cterm=none"
			}
		}

	writeToTheme:
		_, err := vimTheme.WriteString(stringToWrite + "\n")
		if err != nil {
			panic(err)
		}
	}
	if err := scanner.Err(); err != nil {
		panic(err)
	}

	err = os.WriteFile(outputPath, []byte(vimTheme.String()), 0644)
	if err != nil {
		panic(err)
	}
	fmt.Printf("Created alba.vim from alba.lua theme: %s\n", outputPath)
}
