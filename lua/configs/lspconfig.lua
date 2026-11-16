require("nvchad.configs.lspconfig").defaults()

-- En Windows, npm instala shims .cmd; apuntamos a ellos explícitamente
-- para que Neovim pueda lanzarlos (el script sin extensión falla al spawnear).
local is_win = vim.fn.has "win32" == 1
local function cmd(bin)
  return { is_win and (bin .. ".cmd") or bin, "--stdio" }
end

vim.lsp.config("html", { cmd = cmd "vscode-html-language-server" })
vim.lsp.config("cssls", { cmd = cmd "vscode-css-language-server" })

local servers = { "html", "cssls" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
