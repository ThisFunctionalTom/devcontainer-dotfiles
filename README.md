# My Dev Container Settings

Personal Jujutsu settings applied automatically by VS Code when creating my devcontainers.

## What this does

- Ignores executable-bit changes caused by Windows bind mounts.
- Preserves existing file line endings.
- Keeps my preferences outside the projects I contribute to.

## Setup

Add these entries to VS Code's **User Settings (JSON)** on the host computer:

```json
{
    "dev.containers.defaultFeatures": {
        "ghcr.io/eitsupi/devcontainer-features/jujutsu-cli:1": {
            "version": "0.47.1",
            "completion": "dynamic"
        }
    },
    "dev.containers.defaultExtensions": [
        "openai.chatgpt",
        "jjx.jjx"
    ],
    "dotfiles.repository": "YOUR-USERNAME/devcontainer-dotfiles",
    "dotfiles.targetPath": "~/dotfiles",
    "dotfiles.installCommand": "install.sh"
}
```

Replace `YOUR-USERNAME` with your GitHub username. Merge these entries with any existing settings.

Then run **Dev Containers: Rebuild Container**.

VS Code installs Jujutsu through the default Feature and runs this repository's `install.sh` to apply my settings.

## Verify

Inside the container, run:

```sh
jj --version
jj config get working-copy.exec-bit-change
jj config get working-copy.eol-conversion
```

The settings should report `ignore` and `none`.

These preferences apply to my devcontainers without changing project configuration. Formatters can still make actual content changes.
