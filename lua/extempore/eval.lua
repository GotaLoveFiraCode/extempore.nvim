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

local network = require("extempore.network")
local ui = require("extempore.ui")
local M = {}

-- not even sure if this part is necessary, tbh
local function clean_content(lines)
	local cleaned = {}
	for _, line in ipairs(lines) do
		-- remove anything after a semicolon (comments)
		local code = line:gsub(";.*", "")
		code = code:gsub("%s+$", "")
		if code ~= "" then
			table.insert(cleaned, code)
		end
	end
	return table.concat(cleaned, " ") .. "\r\n"
end

function M.send_block()
	local cursor = vim.api.nvim_win_get_cursor(0)
	local cur_idx = cursor[1] - 1 -- 0-indexed
	local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)

	local start_line = cur_idx
	while start_line >= 0 do
		if lines[start_line + 1]:match("^%(") then
			break
		end
		start_line = start_line - 1
	end

	if start_line < 0 then
		return
	end

	local left, right = 0, 0
	local end_line = start_line

	for i = start_line + 1, #lines do
		local line = lines[i]
		local _, l_found = line:gsub("%(", "")
		local _, r_found = line:gsub("%)", "")
		left, right = left + l_found, right + r_found
		end_line = i - 1

		if left > 0 and left == right then
			break
		end
	end

	-- ensure the cursor was actually inside the block :|
	if end_line >= cur_idx then
		local content = vim.api.nvim_buf_get_lines(0, start_line, end_line + 1, false)
		network.send(clean_content(content))
		ui.flash(start_line, end_line)
	end
end

function M.send_file()
	local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
	network.send(clean_content(lines))
	ui.flash(0, #lines - 1)
end

return M
