package main

import (
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"runtime"
	"sort"
	"strings"
	"sync"
)

func langDisplayName(lang string) string {
	names := map[string]string{
		"cpp":        "C++",
		"csharp":     "C#",
		"css":        "CSS",
		"html":       "HTML",
		"javascript": "JavaScript",
		"json":       "JSON",
		"objectivec": "Objective-C",
		"ocaml":      "OCaml",
		"php":        "PHP",
		"powershell": "PowerShell",
		"sql":        "SQL",
		"tsx":        "TSX",
		"typescript": "TypeScript",
		"yaml":       "YAML",
	}
	if name, ok := names[lang]; ok {
		return name
	}
	return strings.ToUpper(lang[:1]) + lang[1:]
}

func generateLangList(root string) string {
	snippetsDir := filepath.Join(root, "src", "snippets")
	snippets, err := os.ReadDir(snippetsDir)
	if err != nil {
		return ""
	}

	var langs []string
	for _, snippet := range snippets {
		if snippet.IsDir() {
			continue
		}
		ext := filepath.Ext(snippet.Name())
		lang := strings.TrimSuffix(snippet.Name(), ext)
		langs = append(langs, lang)
	}
	sort.Strings(langs)

	var sb strings.Builder
	for _, lang := range langs {
		name := langDisplayName(lang)
		fmt.Fprintf(&sb, "      <a href=\"langs/%s.html\">%s</a>\n", lang, name)
	}
	return sb.String()
}

var langToNvimFT = map[string]string{
	"csharp":     "cs",
	"objectivec": "objc",
	"powershell": "ps1",
	"shell":      "sh",
	"tsx":        "typescriptreact",
}

type langResult struct {
	lang string
	err  error
}

func processSnippet(lang, snippetFilename, snippetPath, outputDir string) error {
	snippetContent, err := os.ReadFile(snippetPath)
	if err != nil {
		return fmt.Errorf("reading snippet %s: %w", lang, err)
	}

	tmpInput := filepath.Join(os.TempDir(), "alba-"+snippetFilename)
	tmpOutput := filepath.Join(os.TempDir(), "alba-"+snippetFilename+".html")
	hlDump := filepath.Join(os.TempDir(), "alba-hl-"+snippetFilename+".txt")

	if err := os.WriteFile(tmpInput, snippetContent, 0644); err != nil {
		return fmt.Errorf("writing temp file: %w", err)
	}

	ft := lang
	if mapped, ok := langToNvimFT[lang]; ok {
		ft = mapped
	}

	tmpInit := filepath.Join(os.TempDir(), "alba-init-"+snippetFilename+".lua")
	initContent := []byte(`vim.cmd("packadd nvim.tohtml")
vim.cmd("colorscheme alba")
vim.cmd("syntax on")
`)
	if err := os.WriteFile(tmpInit, initContent, 0644); err != nil {
		return fmt.Errorf("writing temp init: %w", err)
	}
	defer os.Remove(tmpInit)

	cmd := exec.Command("nvim", "--headless",
		"-u", tmpInit,
		"+set ft="+ft,
		"+TOhtml",
		"+wq! "+tmpOutput,
		"+redir! > "+hlDump,
		"+silent highlight",
		"+redir END",
		"+qa!",
		tmpInput)
	if out, err := cmd.CombinedOutput(); err != nil {
		return fmt.Errorf("nvim for %s failed: %s\n%s", lang, err, string(out))
	}

	defer os.Remove(tmpInput)
	defer os.Remove(tmpOutput)
	defer os.Remove(hlDump)

	htmlBytes, err := os.ReadFile(tmpOutput)
	if err != nil {
		return fmt.Errorf("reading TOhtml output: %w", err)
	}
	htmlContent := string(htmlBytes)

	hlBytes, err := os.ReadFile(hlDump)
	if err != nil {
		return fmt.Errorf("reading highlight dump: %w", err)
	}

	re := regexp.MustCompile(`<span class="([^"]+)"`)
	classMatches := re.FindAllStringSubmatch(htmlContent, -1)
	if len(classMatches) == 0 {
		fmt.Fprintf(os.Stderr, "Warning: no highlighted tokens for %s\n", lang)
	}

	classColors := make(map[string]string)
	classItalic := make(map[string]bool)
	classBold := make(map[string]bool)
	for _, m := range classMatches {
		cn := m[1]
		if _, ok := classColors[cn]; ok {
			continue
		}
		reHl := regexp.MustCompile(`(?m)^` + regexp.QuoteMeta(cn) + `\s+xxx\s+(.*)$`)
		hlMatch := reHl.FindStringSubmatch(string(hlBytes))
		if len(hlMatch) < 2 {
			continue
		}
		attrs := hlMatch[1]
		if fgMatch := regexp.MustCompile(`guifg=#(\w+)`).FindStringSubmatch(attrs); fgMatch != nil {
			classColors[cn] = "#" + fgMatch[1]
		}
		classItalic[cn] = strings.Contains(attrs, "gui=italic") || strings.Contains(attrs, "font=italic")
		classBold[cn] = strings.Contains(attrs, "gui=bold")
	}

	var styleBlock strings.Builder
	styleBlock.WriteString("<style>\n")
	written := make(map[string]bool)
	for _, m := range classMatches {
		cn := m[1]
		if written[cn] {
			continue
		}
		written[cn] = true
		color, ok := classColors[cn]
		if !ok {
			continue
		}
		styleBlock.WriteString(fmt.Sprintf(".%s { color: %s", cn, color))
		if classItalic[cn] {
			styleBlock.WriteString("; font-style: italic")
		}
		if classBold[cn] {
			styleBlock.WriteString("; font-weight: bold")
		}
		styleBlock.WriteString(" }\n")
	}
	styleBlock.WriteString("</style>")
	customStyle := styleBlock.String()

	htmlContent = strings.Replace(htmlContent, "<!-- vim: set nomodeline: -->\n", "", 1)
	htmlContent = strings.Replace(htmlContent, "<title>"+tmpInput+"</title>", "<title>Alba - "+langDisplayName(lang)+"</title>", 1)
	htmlContent = strings.Replace(htmlContent, `<meta name="colorscheme" content="alba"></meta>`, "", 1)

	reStyle := regexp.MustCompile(`(?s)<style>.*?</style>`)
	htmlContent = reStyle.ReplaceAllString(htmlContent, "<link rel=\"stylesheet\" href=\"alba.css\">\n"+customStyle)

	htmlContent = strings.Replace(htmlContent, `<body style="display: flex">`, "<body>", 1)
	htmlContent = strings.Replace(htmlContent, "<html>", "<html lang=\"en\">", 1)

	if !strings.Contains(htmlContent, "viewport") {
		htmlContent = strings.Replace(htmlContent, "<head>", "<head>\n  <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">", 1)
	}

	outputPath := filepath.Join(outputDir, lang+".html")
	if err := os.WriteFile(outputPath, []byte(htmlContent), 0644); err != nil {
		return err
	}
	fmt.Println("Generated", outputPath)

	return nil
}

func generateLangSamples(root string) error {
	snippetsDir := filepath.Join(root, "src", "snippets")
	outputDir := filepath.Join(root, "dist", "workshop", "langs")

	if err := os.MkdirAll(outputDir, 0755); err != nil {
		return err
	}

	snippets, err := os.ReadDir(snippetsDir)
	if err != nil {
		return err
	}

	type langEntry struct {
		lang      string
		snippetFilename string
		path      string
	}
	var langEntries []langEntry
	for _, snippet := range snippets {
		if !snippet.IsDir() {
			ext := filepath.Ext(snippet.Name())
			lang := strings.TrimSuffix(snippet.Name(), ext)
			langEntries = append(langEntries, langEntry{lang, snippet.Name(), filepath.Join(snippetsDir, snippet.Name())})
		}
	}

	errs := make(chan langResult, len(langEntries))
	sem := make(chan struct{}, runtime.NumCPU())
	var wg sync.WaitGroup

	for _, le := range langEntries {
		wg.Add(1)
		go func(le langEntry) {
			defer wg.Done()
			sem <- struct{}{}
			defer func() { <-sem }()
			err := processSnippet(le.lang, le.snippetFilename, le.path, outputDir)
			errs <- langResult{le.lang, err}
		}(le)
	}

	wg.Wait()
	close(errs)

	var firstErr error
	for r := range errs {
		if r.err != nil && firstErr == nil {
			firstErr = fmt.Errorf("lang %s: %w", r.lang, r.err)
		}
	}

	return firstErr
}
