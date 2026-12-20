#!/usr/bin/env bats
#
# Neovim and the tools the config relies on (nix/modules/neovim.nix)

load helper

# The version Neovim's workflow tests run on CI, so that flake.lock's refresh fails until they run on a new one
@test "Neovim runs, at the version of Neovim's workflow tests" {
  run -0 login_zsh "nvim --headless -u NONE -i NONE -c 'lua io.stdout:write(\"v\" .. tostring(vim.version()))' -c qall"
  assert_output "$(yq '.jobs.nvim-e2e.env.NVIM_VERSION' "$DOTFILES_PATH/.github/workflows/tests.yml")"
}

@test "clangd runs" {
  run -0 login_zsh 'clangd --version'
}

@test "the tree-sitter CLI runs" {
  # nvim-treesitter builds the parsers with it
  run -0 login_zsh 'tree-sitter --version'
}

@test "the language servers are on PATH" {
  # (nvim/lua/user/plugin/lsp.lua starts only the ones it finds)
  for cmd in codebook-lsp glsl_analyzer lua-language-server nil pyright-langserver \
    tailwindcss-language-server vim-language-server vscode-css-language-server \
    vscode-eslint-language-server vscode-json-language-server yaml-language-server; do
    run -0 login_zsh "command -v $cmd"
  done
}
