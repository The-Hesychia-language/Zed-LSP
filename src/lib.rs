//! Starts `hsy lsp`, the language server of the Hesychia compiler, for `.hsy` files.

use zed_extension_api::{self as zed, settings::LspSettings, LanguageServerId, Result};

struct Hesychia;

impl zed::Extension for Hesychia {
    fn new() -> Self {
        Hesychia
    }

    fn language_server_command(
        &mut self,
        id: &LanguageServerId,
        worktree: &zed::Worktree,
    ) -> Result<zed::Command> {
        // `lsp.hsy.binary.path` in Zed's settings, or `hsy` on the PATH.
        let configured = LspSettings::for_worktree(id.as_ref(), worktree)
            .ok()
            .and_then(|settings| settings.binary)
            .and_then(|binary| binary.path);
        let command = configured
            .or_else(|| worktree.which("hsy"))
            .ok_or("`hsy` is not on the PATH: install Hesychia, or set `lsp.hsy.binary.path`")?;
        Ok(zed::Command { command, args: vec!["lsp".into()], env: worktree.shell_env() })
    }

    /// `lsp.hsy.initialization_options` in Zed's settings, such as the copies among the hints.
    fn language_server_initialization_options(
        &mut self,
        id: &LanguageServerId,
        worktree: &zed::Worktree,
    ) -> Result<Option<zed::serde_json::Value>> {
        Ok(LspSettings::for_worktree(id.as_ref(), worktree)
            .ok()
            .and_then(|settings| settings.initialization_options))
    }
}

zed::register_extension!(Hesychia);
