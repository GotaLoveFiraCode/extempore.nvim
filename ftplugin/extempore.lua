--    Copyright (C) 2011 Timothy Mellor
--    COpyright (C) 2026 Laurens T. Rosinski
--
--    This program is free software: you can redistribute it and/or modify
--    it under the terms of the GNU General Public License as published by
--    the Free Software Foundation, either version 3 of the License, or
--    (at your option) any later version.
--
--    This program is distributed in the hope that it will be useful,
--    but WITHOUT ANY WARRANTY; without even the implied warranty of
--    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
--    GNU General Public License for more details.
--
--    You should have received a copy of the GNU General Public License
--    along with this program.  If not, see <http://www.gnu.org/licenses/>.

local ext = require("extempore")
local opts = { buffer = true, silent = true }

vim.bo.commentstring = ";; %s"

-- TODO: make this user customizable
vim.keymap.set("n", "<Leader>o", ext.connect, opts)
vim.keymap.set("n", "<Leader>O", ext.close, opts)
vim.keymap.set("n", "<Leader>w", ext.send_block, opts)
vim.keymap.set("n", "<Leader>a", ext.send_file, opts)
vim.keymap.set("n", "<BS>", ext.panic, opts)

-- this is probably unnecessary
vim.keymap.set("n", "<Leader>s", function()
	ext.send_mark_selection("<", ">")
end, opts)
vim.keymap.set("n", "]", function()
	ext.send_mark_selection("[", "]")
end, opts)
vim.keymap.set("n", "<Tab>", ext.send_block, opts)
