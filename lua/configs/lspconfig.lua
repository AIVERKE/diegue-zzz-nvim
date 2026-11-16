require("nvchad.configs.lspconfig").defaults()

-- En Windows, npm instala shims .cmd; apuntamos a ellos explícitamente
-- para que Neovim pueda lanzarlos (el script sin extensión falla al spawnear).
local is_win = vim.fn.has "win32" == 1
local function cmd(bin)
  return { is_win and (bin .. ".cmd") or bin, "--stdio" }
end

vim.lsp.config("html", { cmd = cmd "vscode-html-language-server" })
vim.lsp.config("cssls", { cmd = cmd "vscode-css-language-server" })

-- TypeScript / NestJS: autocompletado, decoradores, auto-imports
vim.lsp.config("ts_ls", {
  cmd = cmd "typescript-language-server",
  settings = {
    typescript = {
      preferences = { importModuleSpecifier = "relative" },
      suggest = { autoImports = true, completeFunctionCalls = true },
    },
  },
})
-- ESLint (NestJS lo trae configurado por defecto)
vim.lsp.config("eslint", { cmd = cmd "vscode-eslint-language-server" })

local servers = { "html", "cssls", "ts_ls", "eslint" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
