-- Use ~/.markdownlint-cli2.yaml for every markdown file
return {
  "mfussenegger/nvim-lint",
  opts = {
    linters = {
      ["markdownlint-cli2"] = {
        args = { "--config", vim.fn.expand("~/.markdownlint-cli2.yaml"), "-" },
      },
    },
  },
}
