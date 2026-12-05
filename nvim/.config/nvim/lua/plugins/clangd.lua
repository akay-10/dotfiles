if true then
  return {}
end
return {
  "neovim/nvim-lspconfig",

  opts = {
    servers = {
      clangd = {
        on_attach = function(client, bufnr)
          local name = vim.api.nvim_buf_get_name(bufnr)

          -- Prevent clangd features on non-file buffers
          if not name:match("^/") then
            vim.schedule(function()
              vim.lsp.buf_detach_client(bufnr, client.id)
            end)
            return
          end
        end,
      },
    },
  },
}
