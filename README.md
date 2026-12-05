# FEiN

FEiN is a small desktop app for running open-weight language models locally. You search Hugging Face for a GGUF model, download it, and chat with it on your own machine. Nothing is sent to a cloud LLM.

> **Note:** This is a private, small learning project. I built it to learn Flutter and local LLM inference. It isn't production software: expect rough edges, no tests, and hard-coded paths in the packaging scripts.

## What it does

- **Model search:** queries the Hugging Face API for GGUF models.
- **Download:** fetches every file in the model repo, with a progress bar.
- **Local chat:** starts a bundled [llama.cpp](https://github.com/ggml-org/llama.cpp) `llama-server` on `127.0.0.1:8080` and streams replies into a chat UI. `<think>…</think>` reasoning is shown separately.
- **Per-model chat history:** chats are saved as JSON next to each model.

Built with Flutter and `provider`. Linux and Windows are the real targets. The other platform folders are only Flutter scaffolding.

## Requirements

- Flutter SDK (Dart `^3.6.1`; developed with Flutter 3.29)
- On Linux: the usual Flutter desktop build tools (`clang`, `cmake`, `ninja-build`, `pkg-config`, `libgtk-3-dev`), plus `libayatana-appindicator3-dev` for the tray plugin
- A [Hugging Face access token](https://huggingface.co/settings/tokens), used for model search
- Enough disk and RAM for the models you want to run

The llama.cpp binaries are already included under `lib/llama/`, so you don't need to install llama.cpp separately.

## Setup

1. Clone the repo and fetch dependencies:

   ```bash
   flutter pub get
   ```

2. Create a `.env` file in the project root. This is required: the app won't start without it.

   ```env
   HF_KEY=hf_your_token_here
   LLAMA_PATH=
   ```

   `.env` is gitignored, so it never gets committed. It is bundled into the app as an asset, so a build contains whatever token was in `.env` when you built it.

## Running

```bash
flutter run -d linux     # or: flutter run -d windows
```

## Using the app

1. On first launch there are no models yet, so the **model search** screen opens. Search for a model (for example `qwen gguf`) and download one. Small quantized models (Q4, a few GB) are the easiest place to start.
2. When the download finishes, the app starts `llama-server` with that model automatically.
3. Open a chat and start typing. Replies stream in, and you can cancel a reply partway through.
4. Switch models from the sidebar. The server restarts with the selected model, and each model keeps its own chats.

Models and chats are stored in the app support directory (on Linux, `~/.local/share/com.example.fein_app/`), with one folder per model:

```
<model name>/
  *.gguf          # the model file that gets loaded
  finished.txt    # written when the download is complete
  chats/<chat>    # chat history (JSON)
```

## Building and installing

**Linux (.deb)**

```bash
./build.sh                  # builds the app and packs it into fein.deb
sudo apt install ./fein.deb
fein                        # run it
```

**Windows**

```bash
flutter build windows
```

Then compile `fein_installer.iss` with [Inno Setup](https://jrsoftware.org/isinfo.php). The source paths in that script are hard-coded to the author's machine, so change them first.

## Development

```bash
flutter analyze
```

There are no tests yet. For how the code is organized, see [`CLAUDE.md`](CLAUDE.md).
