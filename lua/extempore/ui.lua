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

local config = require("extempore.config")
local ns_id = vim.api.nvim_create_namespace("extempore_flash")
local repl_buf = nil
local repl_win = nil
local M = {}

function M.flash(start_line, end_line)
	local bufnr = vim.api.nvim_get_current_buf()
	-- ensure lines are within buffer range
	local line_count = vim.api.nvim_buf_line_count(bufnr)
	end_line = math.min(end_line, line_count - 1)

	vim.highlight.range(bufnr, ns_id, config.options.flash_hl_group, { start_line, 0 }, { end_line, -1 })

	vim.defer_fn(function()
		if vim.api.nvim_buf_is_valid(bufnr) then
			vim.api.nvim_buf_clear_namespace(bufnr, ns_id, 0, -1)
		end
	end, config.options.flash_time)
end

function M.ensure_repl_buf()
	if repl_buf and vim.api.nvim_buf_is_valid(repl_buf) then
		return repl_buf
	end

	repl_buf = vim.api.nvim_create_buf(false, true)
	vim.bo[repl_buf].bufhidden = "hide"
	vim.bo[repl_buf].filetype = "extempore-repl"
	vim.bo[repl_buf].swapfile = false

	return repl_buf
end

function M.append_repl(text)
	local buf = M.ensure_repl_buf()

	local lines = vim.split(text, "\n", { plain = true })

	vim.schedule(function()
		if not vim.api.nvim_buf_is_valid(buf) then
			return
		end

		vim.api.nvim_buf_set_lines(buf, -1, -1, false, lines)

		if repl_win and vim.api.nvim_win_is_valid(repl_win) then
			local line_count = vim.api.nvim_buf_line_count(buf)
			vim.api.nvim_win_set_cursor(repl_win, { line_count, 0 })
		end
	end)
end

function M.open_repl()
	local buf = M.ensure_repl_buf()

	vim.cmd("botright split")
	repl_win = vim.api.nvim_get_current_win()
	vim.api.nvim_win_set_buf(repl_win, buf)
end

function M.close_repl()
	if repl_win and vim.api.nvim_win_is_valid(repl_win) then
		vim.api.nvim_win_close(repl_win, true)
		repl_win = nil
	end
end

function M.toggle_repl()
	if repl_win and vim.api.nvim_win_is_valid(repl_win) then
		M.close_repl()
	else
		M.open_repl()
	end
end

return M
