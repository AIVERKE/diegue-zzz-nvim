require "nvchad.autocmds"

-- `nvim <carpeta>` (p. ej. desde yazi): entrar a la carpeta y abrir nvim-tree.
-- Hace falta porque netrw está desactivado y nvim-tree se carga bajo demanda.
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function(data)
    if vim.fn.isdirectory(data.file) ~= 1 then
      return
    end
    vim.cmd.cd(data.file)
    -- nvdash ya borró el buffer de la carpeta y se muestra en su lugar;
    -- si no lo hizo, lo cambiamos por uno vacío.
    if vim.api.nvim_buf_is_valid(data.buf) then
      vim.cmd.enew()
      vim.cmd.bwipeout(data.buf)
    end
    -- que la tabufline no guarde el id del buffer borrado
    vim.t.bufs = vim.tbl_filter(vim.api.nvim_buf_is_valid, vim.t.bufs or {})
    require("nvim-tree.api").tree.open()
  end,
})
