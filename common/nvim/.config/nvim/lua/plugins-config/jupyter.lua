-- lua/plugins/molten.lua (o el nombre que prefieras en tu carpeta de plugins)

-- Variables globales de configuración (fuera del bloque del plugin)
vim.g.molten_auto_open_output = false
vim.g.molten_image_provider = "none" -- Cambiar a "image.nvim" si configuras visualización de gráficos
vim.g.molten_wrap_output = true
vim.g.molten_virt_text_output = true
vim.g.molten_virt_lines_off_by_1 = true

-- Puedes mover estas variables a tu archivo `core.basic` si prefieres 
-- tener todos los vim.g centralizados allí.

return {
  "benlubas/molten-nvim",
  version = "^1.0.0", -- Opcional, para mayor estabilidad
  build = ":UpdateRemotePlugins",
  event = "VeryLazy",
  -- dependencies = { "3rd/image.nvim" }, -- Descomentar si vas a renderizar imágenes/gráficos
  keys = {
    { "<leader>mi", "<Cmd>MoltenInit<CR>", desc = "Inicializar kernel de Jupyter" },
    { "<leader>ml", "<Cmd>MoltenEvaluateLine<CR>", desc = "Evaluar línea actual" },
    { "<leader>mv", "<Cmd><C-u>MoltenEvaluateVisual<CR>gv", mode = "v", desc = "Evaluar selección visual" },
    { "<leader>me", "<Cmd>MoltenEvaluateOperator<CR>", desc = "Evaluar operador (ej: meip)" },
    { "<leader>mo", "<Cmd>MoltenShowOutput<CR>", desc = "Mostrar ventana de salida" },
    { "<leader>mh", "<Cmd>MoltenHideOutput<CR>", desc = "Ocultar ventana de salida" },
    { "<leader>md", "<Cmd>MoltenDelete<CR>", desc = "Borrar salida de la celda" },
  },
}
