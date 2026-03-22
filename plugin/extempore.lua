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

if vim.g.loaded_extempore_nvim then
	return
end
vim.g.loaded_extempore_nvim = true

local ext = require("extempore")

vim.api.nvim_create_user_command("ExtemporeConnect", function()
	ext.connect()
end, {})
vim.api.nvim_create_user_command("ExtemporeDisconnect", function()
	ext.close()
end, {})
vim.api.nvim_create_user_command("ExtemporePanic", function()
	ext.panic()
end, {})
vim.api.nvim_create_user_command("ExtemporeToggleRepl", function()
	require("extempore.ui").toggle_repl()
end, {})
