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

local M = {}

M.defaults = {
	host = "127.0.0.1",
	port = 7099,
	flash_time = 150,
	flash_hl_group = "Visual",
}

M.options = vim.deepcopy(M.defaults)

function M.setup(user_opts)
	M.options = vim.tbl_deep_extend("force", M.defaults, user_opts or {})
end

return M
