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
local uv = vim.loop
local M = { client = nil }

function M.connect()
	-- TODO: make this more robust
	if M.client then
		-- print("Extempore: Already connected, LMAO. Why are you bothering me?!")
		require("extempore.ui").append_repl("Already connected, LMAO. Why are you bothering me?!")
		return
	end

	M.client = uv.new_tcp()
	M.client:connect(config.options.host, config.options.port, function(err)
		if err then
			M.client:close()
			M.client = nil
			return vim.schedule(function()
				-- print("Extempore Error: " .. err)
				require("extempore.ui").append_repl(err)
			end)
		end

		M.client:read_start(function(err, data)
			if err then
				vim.schedule(function()
					-- print("Extempore read error: " .. err)
					require("extempore.ui").append_repl(err)
				end)
				return
			end

			if data then
				vim.schedule(function()
					-- print("Extempore: " .. data)
					require("extempore.ui").append_repl(data)
				end)
			end
		end)

		vim.schedule(function()
			-- print("Extempore: Connected to " .. config.options.host)
			require("extempore.ui").open_repl()
			require("extempore.ui").append_repl("Connected to " .. config.options.host)
		end)
	end)
end

function M.send(text)
	if not M.client then
		return print("Extempore: Not connected. I'm feeling lonely… why don’t you love me?!")
	end
	if text and text ~= "" then
		M.client:write(text)
	end
end

function M.close()
	-- TODO: make this more robust
	if M.client then
		M.client:close()
		M.client = nil
		print("Extempore: Connection closed. Why you leave me?!")
		require("extempore.ui").append_repl("Connection closed. Why you leave me?!")
		require("extempore.ui").close_repl()
	end
end

return M
