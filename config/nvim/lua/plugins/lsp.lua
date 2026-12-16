return {
  {
    'neovim/nvim-lspconfig',
    config = function()
      local servers = {
        'lua_ls',
        'pyright',
        'ts_ls',
        'jsonls',
        'yamlls',
        'taplo',
        'nixd',
        'bashls',
        'terraformls',
        'rust_analyzer',
        'astro',
        'tailwindcss',
        'cssls',
        'html',
        'emmet_language_server',
        'marksman',
        'ansiblels',
      }

      for _, server in ipairs(servers) do
        vim.lsp.enable(server)
      end

      -- cssls custom rule for Tailswind v4 directives.
      vim.lsp.config('cssls', {
        settings = {
          css = { lint = { unknownAtRules = 'ignore' } },
          scss = { lint = { unknownAtRules = 'ignore' } },
          less = { lint = { unknownAtRules = 'ignore' } },
        },
      })

      -- Attach yamlls to Ansible buffers too, so SchemaStore completion/validation stays.
      vim.lsp.config('yamlls', {
        filetypes = { 'yaml', 'yaml.docker-compose', 'yaml.gitlab', 'yaml.helm-values', 'yaml.ansible' },
      })

      -- Disable astro LSP formatting (it requires prettier + prettier-plugin-astro,
      -- which we don't install). Biome handles .astro formatting via conform.nvim.
      vim.lsp.config('astro', {
        on_attach = function(client, _bufnr)
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end,
      })
    end,
  },
}
