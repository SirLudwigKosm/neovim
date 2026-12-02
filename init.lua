--Punto de entrada para nvim
~/.config/nvim/init.lua
--ATAJO CON LEADER
--variables globales que defino yo    
vim.g.mapleader=" "

--OPCIONES BASICAS
vim.opt.<opcion>=valor
vim.opt.showmode=false --Ocultar INSERT
vim.opt.number=true --NUMEROS DE LINEA
vim.opt.relativenumber=false --NUMEROS RELATIVOS

vim.opt.expandtab=true --la tecla Tab inserta espacios
vim.opt.shiftwidth=4 --ancho de cada nivel de indentacion
vim.opt.tabstop=4 --ancho visual de un tab

vim.opt.mouse="a" --mouse activo en todos los modos
vim.opt.cursorline=true --resaltar la linea del cursos
vim.opt.clipboard="unnamedplus" --usar el portapapeles del sisstema
vim.opt.termguicolors=true --colores de 24 bits

--ATAJOS 
--vim-keymap.set (modo, tecla, accion, opciones)
--  modo: "n" normal, "i" insert, "v" visual, "t" terminal
--accion: un string de comando o una funcion de lua

vim.keymap.set("n", "<leader>h", function()
    print(vim.fn.expand("%:p"))
end, { desc = "Mostrar ruta del archivo" })

vim.keymap.set("n", "<leader>w", "<cmd>write<cr>", { desc = "Guardar" })
vim.keymap.set("n", "<leader>q", "<cmd>quit<cr>", { desc = "Salir" })
vim.keymap.set("i", "jk", "<esc>", { desc = "Salir del modo Insert" })

-- LAZY NVIM 
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none", "--branch=stable",
        "https://github.com/folke/lazy.nvim.git", lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)  -- añadirlo a la ruta donde Neovim busca Lua

-- "plugins" = carga TODOS los archivos de lua/plugins/*.lua
-- (cada uno devuelve una tabla con la lista de plugins)
require("lazy").setup("plugins")

--MODULOS
require("config.arasaka").apply()   -- tema rojo Arasaka (lua/config/arasaka.lua)
require("config.lsp")               -- clangd y rust-analyzer (lua/config/lsp.lua)
require("config.runner").setup()    -- compilar y ejecutar (lua/config/runner.lua)