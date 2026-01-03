return {
  "nvimtools/none-ls.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvimtools/none-ls-extras.nvim",
  },
  config = function()
    local null_ls = require "null-ls"
    null_ls.setup({
      sources = {
        require("none-ls.diagnostics.eslint_d").with({
          condition = function(utils)
            return utils.root_has_file({ "node_modules/.bin/eslint" })
          end
        }),
        require("none-ls.formatting.eslint_d").with({
          condition = function(utils)
            return utils.root_has_file({ "node_modules/.bin/eslint" })
          end
        }),
        null_ls.builtins.formatting.prettierd.with({
          condition = function(utils)
            return utils.root_has_file({ "node_modules/.bin/prettier" }) and utils.root_has_file({ ".prettierrc", ".prettierrc.json" })
          end
        }),
      },
      debug = false,
    })
  end
}
