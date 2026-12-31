# ogorek

ogorek formats [Gherkin](https://cucumber.io/docs/gherkin/reference) feature files. It started as a port of
[augurken](https://github.com/judimator/augurken) 1.4.1 to [Blood](https://blood-lang.org).

## Install

Download the binary for your platform from the [latest release](https://github.com/aglowienka/ogorek/releases/latest).

| File | Platform |
|---|---|
| `ogorek-linux-amd64` | Ubuntu 24.04 or newer on x86-64 |
| `ogorek-linux-arm64` | Ubuntu 24.04 or newer on arm64 |
| `ogorek-macos-arm64` | macOS 26 or newer on Apple Silicon |

Make it executable with `chmod +x`.

## Build

You need Blood 0.0.28.

```shell
blood build -o dist/ogorek
```

## Usage

```shell
ogorek format path/to/file.feature   # format one file
ogorek format path/to/features       # format every .feature file in a folder and its subfolders
ogorek check path/to/features        # report files that are not formatted, change nothing
ogorek format path/to/features -i 4  # indent with 4 spaces, the default is 2
ogorek completion zsh                # print a completion script for bash, zsh or fish
```

ogorek writes its messages to standard error. It exits with 0 on success and with 1 after any error.

## What it does

- It indents every line by its place in the document.
- It aligns the columns of tables.
- It puts an empty line before `Background`, `Rule`, `Scenario`, `Example`, `Scenario Outline` and `Examples` when
  there is none. Tags and comments that belong to the block stay with it.
- It keeps at most two empty lines in a row, except in doc strings.
- It lays out JSON in doc strings, one item per line. The JSON may contain placeholders such as `<name>`.
- It removes the white space between the items of JSON in table cells.
- It supports the keywords of every language in Gherkin 28. Choose one with a `# language: pl` header.
- It keeps the line breaks and the byte order mark of the file.
- It detects files that are not in UTF-8 and converts them to UTF-8.

## Differences from augurken

ogorek fixes these bugs of augurken.

| Input | augurken 1.4.1 | ogorek |
|---|---|---|
| UTF-8 file with few accented letters | May convert it as ISO-8859-1, see [issue 4](https://github.com/judimator/augurken/issues/4) | Reads valid UTF-8 as UTF-8 |
| `# language:` header | Crashes | Formats the file and keeps the header |
| Table with two or more comments before a step | Deletes rows | Keeps the rows |
| `\\` in a table cell | Writes `\` | Keeps it |
| Text after the last `\|` of a row | Deletes it | Keeps it |
| `\"\"\"` in a doc string | Removes the escapes | Keeps it |
| Media type, such as `"""json` | Deletes it | Keeps it |
| Indented lines in a doc string that is not JSON | Removes the indentation | Keeps it relative to the opening `"""` |
| Line break inside a JSON string in a doc string | Replaces it with a space | Leaves the doc string as text |
| Comment after tags | Deletes it | Keeps it |
| Step keyword without text | Removes the last space, so the file no longer parses | Keeps the space |
| File without a line break | Reports a parse error | Formats it |
| Tags and comments below `Rule:` | Indents them one level too little | Aligns them with the line below |
| Tag followed by a blank line | Moves it to column 0 | Aligns it with the next line that is not blank |
| Comment directly below a line, before a blank line or the end of the file | Aligns it with the scenarios or moves it to column 0 | Aligns it with the line above |
| Comment between two blank lines | Moves it to column 0 | Leaves it where it is |
| Comment between two lines of different levels | Aligns it with the line below | Aligns it with the line it was aligned with, or else with the line below |
| Rows with different numbers of cells | Can misalign the extra cells | Aligns them |
| ISO-8859-2 and windows-1250 files | Reads them as ISO-8859-1 | Reads them correctly |
| Bytes that the detected encoding does not define | Replaces them with `U+FFFD` | Reports an error and leaves the file unchanged |
| Link to a folder as the path | Does nothing | Formats the files in it |
| Negative indent | Crashes | Reports an error |

Other differences:

- `format` writes a file only when its contents change.
- `format` adds missing empty lines before blocks and removes surplus ones. augurken keeps the empty lines as they
  are.
- Folders are processed in name order.
- `completion` does not support PowerShell.

UTF-32, GB-18030, ISO-2022-KR and ISO-2022-CN files are reported as an error, and ogorek does not change them.

## Development

```shell
blood test
blood lint
```

`testdata/cases` holds pairs of input and expected files. `testdata/upstream` holds the test files of augurken.
`tools/generate_tables.py` writes the `*_table.blood` files from the upstream Go sources.

## Release

Run the Release workflow on `main`. It does these steps:

1. It chooses the version from the conventional commits since the last tag. A breaking change raises the major
   version, `feat` raises the minor version, and every other commit raises the patch version.
2. It tests and builds ogorek on every platform.
3. It pushes a commit with the new version to `main` and tags it.
4. It creates the GitHub release with the changelog and the binaries.

## License

MIT, see [LICENSE](LICENSE). [LICENSE-THIRD-PARTY.md](LICENSE-THIRD-PARTY.md) lists the licenses of derived code.
