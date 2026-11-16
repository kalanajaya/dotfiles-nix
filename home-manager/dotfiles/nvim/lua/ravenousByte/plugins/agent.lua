return {
  --[[
  {
    'yetone/avante.nvim',
    event = 'VeryLazy',
    build = 'make', -- Make sure gnumake, cargo, and rustc are in your Nix environment
    opts = {
      -- Set your default provider here
      provider = 'openai', -- Options: "claude", "openai", "copilot", "azure", "gemini", "ollama"
      auto_suggestions_provider = 'openai',

      -- Provider-specific configurations
      openai = {
        endpoint = 'https://api.openai.com/v1',
        model = 'gpt-4o',
        temperature = 0,
        max_tokens = 4096,
      },

      claude = {
        endpoint = 'https://api.anthropic.com',
        model = 'claude-3-5-sonnet-20240620',
        temperature = 0,
        max_tokens = 4096,
      },

      gemini = {
        endpoint = 'https://generativelanguage.googleapis.com/v1beta/models',
        model = 'gemini-1.5-pro-latest',
        temperature = 0,
        max_tokens = 4096,
      },
    },
    dependencies = {
      'nvim-treesitter/nvim-treesitter',
      'stevearc/dressing.nvim',
      'nvim-lua/plenary.nvim',
      'MunifTanjim/nui.nvim',
    },
  },]]
}
