return {
  {
    "stevearc/conform.nvim",
    event = 'BufWritePre', -- Descomenta esto para formatear al guardar
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "GCBallesteros/jupytext.nvim",
    lazy = false, -- debe cargarse antes de abrir un .ipynb
    init = function()
      -- jupytext se instaló con `pip --user`; añadimos su carpeta al PATH de Neovim
      local scripts = vim.fn.expand "$APPDATA/Python/Python314/Scripts"
      if vim.fn.isdirectory(scripts) == 1 then
        vim.env.PATH = scripts .. ";" .. vim.env.PATH
      end
    end,
    opts = {
      style = "percent", -- celdas delimitadas con "# %%"
      output_extension = "auto",
      force_ft = nil,
    },
  },

  {
    "benlubas/molten-nvim",
    version = "^1.0.0",
    build = ":UpdateRemotePlugins",
    ft = { "python", "markdown" },
    init = function()
      vim.g.molten_output_win_max_height = 20
      vim.g.molten_auto_open_output = true
      vim.g.molten_virt_text_output = true -- muestra el resultado bajo la celda
      vim.g.molten_wrap_output = true
      -- La terminal no puede dibujar imágenes: las gráficas se abren en el visor de Windows
      vim.g.molten_auto_image_popup = true
    end,
    config = function()
      local map = vim.keymap.set
      -- Busca un venv (activo, o .venv/venv/env subiendo desde el archivo actual),
      -- registra su kernel si hace falta e inicia Molten con él.
      local function find_venv()
        if vim.env.VIRTUAL_ENV then return vim.env.VIRTUAL_ENV end
        local start = vim.fn.expand "%:p:h"
        for _, name in ipairs { ".venv", "venv", "env" } do
          local found = vim.fs.find(name, { path = start, upward = true, type = "directory" })[1]
          if found and vim.fn.filereadable(found .. "/Scripts/python.exe") == 1 then return found end
        end
      end

      local function init_kernel()
        local venv = find_venv()
        if not venv then
          vim.notify("No se encontró venv; elige un kernel de la lista", vim.log.levels.WARN)
          return vim.cmd "MoltenInit"
        end
        local py = venv .. "/Scripts/python.exe"
        local name = "venv-" .. vim.fn.fnamemodify(venv, ":h:t"):gsub("[^%w_-]", "_"):lower()
        local spec = vim.fn.expand "$APPDATA/jupyter/kernels/" .. name
        if vim.fn.isdirectory(spec) == 0 then
          vim.notify("Registrando kernel " .. name .. " ...")
          local out = vim.fn.system { py, "-m", "ipykernel", "install", "--user", "--name", name }
          if vim.v.shell_error ~= 0 then
            vim.notify(
              "Falta ipykernel en el venv. Ejecuta:" .. string.char(10) .. py .. " -m pip install ipykernel",
              vim.log.levels.ERROR
            )
            return
          end
        end
        vim.cmd("MoltenInit " .. name)
      end

      map("n", "<leader>mi", init_kernel, { desc = "Molten iniciar kernel (venv del proyecto)" })
      map("n", "<leader>mI", ":MoltenInit<CR>", { silent = true, desc = "Molten elegir kernel de la lista" })
      map("n", "<leader>ml", ":MoltenEvaluateLine<CR>", { silent = true, desc = "Molten ejecutar línea" })
      map("v", "<leader>mr", ":<C-u>MoltenEvaluateVisual<CR>gv", { silent = true, desc = "Molten ejecutar selección" })
      map("n", "<leader>mc", ":MoltenReevaluateCell<CR>", { silent = true, desc = "Molten re-ejecutar celda" })
      map("n", "<leader>mo", ":noautocmd MoltenEnterOutput<CR>", { silent = true, desc = "Molten ver salida" })
      map("n", "<leader>mh", ":MoltenHideOutput<CR>", { silent = true, desc = "Molten ocultar salida" })
      map("n", "<leader>md", ":MoltenDelete<CR>", { silent = true, desc = "Molten borrar celda" })
      map("n", "<leader>mx", ":MoltenInterrupt<CR>", { silent = true, desc = "Molten interrumpir" })

      -- Ejecutar la celda "# %%" actual
      map("n", "<leader>mm", function()
        local cur = vim.fn.line "."
        local s = vim.fn.search("^# %%", "bcnW")
        local e = vim.fn.search("^# %%", "nW")
        s = (s == 0) and 1 or s + 1
        e = (e == 0) and vim.fn.line "$" or e - 1
        if s > e then return end
        vim.fn.MoltenEvaluateRange(s, e)
        vim.api.nvim_win_set_cursor(0, { cur, 0 })
      end, { desc = "Molten ejecutar celda # %%" })

      -- Ejecutar todas las celdas "# %%" del archivo, en orden (salta las de markdown)
      map("n", "<leader>mA", function()
        local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
        local starts = {}
        for i, l in ipairs(lines) do
          if l:match "^# %%%%" then table.insert(starts, i) end
        end
        if #starts == 0 then
          return vim.fn.MoltenEvaluateRange(1, #lines) -- sin celdas: todo el archivo
        end
        for k, s in ipairs(starts) do
          local e = (starts[k + 1] or (#lines + 1)) - 1
          if not lines[s]:match "%[markdown%]" and e > s then
            vim.fn.MoltenEvaluateRange(s + 1, e)
          end
        end
      end, { desc = "Molten ejecutar TODAS las celdas" })
    end,
  },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      preset = "obsidian",
      completions = { lsp = { enabled = true } },
    },
    config = function(_, opts)
      require("render-markdown").setup(opts)
      vim.keymap.set("n", "<leader>mR", "<cmd>RenderMarkdown toggle<CR>", { desc = "Markdown render on/off" })
      vim.keymap.set("n", "<leader>mP", "<cmd>RenderMarkdown preview<CR>", { desc = "Markdown render vista lateral" })
    end,
  },

  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreview", "MarkdownPreviewToggle", "MarkdownPreviewStop" },
    ft = { "markdown" },
    build = function()
      vim.fn["mkdp#util#install"]()
    end,
    init = function()
      vim.g.mkdp_auto_start = 0
      vim.g.mkdp_auto_close = 1
      vim.g.mkdp_filetypes = { "markdown" }
    end,
    config = function()
      vim.keymap.set("n", "<leader>mp", "<cmd>MarkdownPreviewToggle<CR>", { desc = "Markdown preview en navegador" })
    end,
  },

  -- nvim-tree: en Windows `git status` tarda más que los 400 ms por defecto
  -- (sobre todo al arrancar o en repos grandes) y nvim-tree apagaba el git.
  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      git = { timeout = 3000 },
      -- Mostrar siempre .env, .env.local, .env.example... aunque estén en .gitignore
      -- (el resto de ignorados sigue oculto; `I` en el árbol los muestra todos).
      filters = {
        exclude = { "[/\\]%.env[^/\\]*$" },
      },
    },
  },

  -- Yazi flotante dentro de nvim
  {
    "mikavilpas/yazi.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = { { "nvim-lua/plenary.nvim", lazy = true } },
    keys = {
      { "<leader>-", mode = { "n", "v" }, "<cmd>Yazi<cr>", desc = "Yazi en el archivo actual" },
      { "<leader>yw", "<cmd>Yazi cwd<cr>", desc = "Yazi en el directorio de trabajo" },
      { "<leader>yr", "<cmd>Yazi toggle<cr>", desc = "Yazi reanudar última sesión" },
    },
    opts = {
      open_for_directories = false, -- las carpetas las sigue abriendo nvim-tree
      keymaps = { show_help = "<f1>" },
    },
  },

  -- Lazygit en ventana flotante
  {
    "kdheepak/lazygit.nvim",
    cmd = { "LazyGit", "LazyGitCurrentFile", "LazyGitFilter", "LazyGitFilterCurrentFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
    init = function()
      -- `e` en lazygit abre el archivo en este nvim, no en uno anidado
      require("custom.lazygit_open").setup()
    end,
    keys = {
      { "<leader>gg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
    },
  },

  -- Resaltar y buscar TODO / FIXME / NOTE...
  {
    "folke/todo-comments.nvim",
    event = "User FilePost",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
    keys = {
      { "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Buscar TODOs (Telescope)" },
      { "]t", function() require("todo-comments").jump_next() end, desc = "Siguiente TODO" },
      { "[t", function() require("todo-comments").jump_prev() end, desc = "TODO anterior" },
    },
  },
}
