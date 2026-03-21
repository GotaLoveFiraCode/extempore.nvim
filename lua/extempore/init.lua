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

M.setup = function(opts)
	require("extempore.config").setup(opts)
end

local function req(module)
	return require("extempore." .. module)
end

M.connect = function()
	req("network").connect()
end
M.close = function()
	req("network").close()
end
M.send_block = function()
	req("eval").send_block()
end
M.send_file = function()
	req("eval").send_file()
end

M.panic = function()
	req("network").send("(bind-func dsp (lambda (in:SAMPLE time:i64 channel:SAMPLE data:SAMPLE*) 0.0))\r\n")
end

return M
