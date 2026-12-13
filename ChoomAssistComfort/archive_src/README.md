# ChoomAssistComfort archive source

Localization CR2W is built from `choomassist_comfort/localization/en-us.json.json`
(WolvenKit export format) via WolvenKit.CLI:

```bash
export DOTNET_ROOT="$HOME/.dotnet"
export PATH="$HOME/.dotnet:$PATH"
WK=/path/to/WolvenKit.CLI
"$WK" convert deserialize choomassist_comfort/localization/en-us.json.json
# produces en-us.json (CR2W) beside the .json.json
mkdir -p pack/choomassist_comfort/localization
cp choomassist_comfort/localization/en-us.json pack/choomassist_comfort/localization/
"$WK" pack pack -o ../archives
# rename packed archive to ChoomAssistComfort.archive if needed
```

Ship `archives/ChoomAssistComfort.archive` + `archives/ChoomAssistComfort.archive.xl`.
