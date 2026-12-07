# PAL for Claude

`/pal` makes Claude ask two models running on this Mac, Llama 3.1 (Meta) and Mistral Nemo (Mistral), for a consensus, then give one combined answer. The models are reached through [PAL MCP](https://github.com/BeehiveInnovations/pal-mcp-server) and [Ollama](https://ollama.com). No provider keys are set, so none of your questions or files leave the Mac through PAL.

## Use

```
/pal should this table have a composite index?
```

With no question, `/pal` uses what the chat is working on.

## Customize

Edit a file, run `./install.sh`, restart Claude.

| To change | Edit |
|---|---|
| Which models `/pal` asks, and how Claude combines their answers | `skills/pal/SKILL.md` |
| The models PAL knows, their short names and how much they can read | `local_models.json` |
| Which PAL tools are on, and the default model | `pal.env` |
| The models' reading window (16384 tokens) | `install.sh` and `context_window` in `local_models.json` |

To add a model: `ollama pull <model>`, add it to the loop in `install.sh` and to `local_models.json`, then name it in `skills/pal/SKILL.md`.

## Install

Once per Mac. Keep this folder: Claude and PAL read from it.

```bash
brew install ollama && brew services start ollama
```

```bash
ollama pull llama3.1:8b && ollama pull mistral-nemo
```

```bash
git clone https://github.com/BeehiveInnovations/pal-mcp-server.git ~/pal-mcp-server
```

Answer Y to both questions, which register PAL with Claude Code and Claude Desktop:

```bash
cd ~/pal-mcp-server && ./run-server.sh
```

```bash
./install.sh
```

`PAL_DIR=<folder> ./install.sh` if PAL is somewhere else.

`install.sh` replaces PAL's `.env`. The one it found first is kept beside it as `.env.claude-pal.backup`.
