local function indent_filetype(filetype, key, value)
	vim.api.nvim_create_autocmd({ "FileType" }, { pattern = filetype, command = "setlocal " .. key .. "=" .. value })
end

local function spacify_filetype(filetype, tab_size)
	vim.api.nvim_create_autocmd({ "FileType" }, { pattern = filetype, command = "setlocal expandtab" })
	indent_filetype(filetype, "tabstop", tab_size)
	indent_filetype(filetype, "shiftwidth", tab_size)
	indent_filetype(filetype, "softtabstop", tab_size)
end

spacify_filetype("php", 4)
spacify_filetype("python2", 4)
spacify_filetype("python", 4)
spacify_filetype("javascript", 2)
spacify_filetype("typescript", 2)
spacify_filetype("json", 2)
spacify_filetype("jsonc", 2)
spacify_filetype("html", 2)

indent_filetype("hare", "tabstop", 2)
indent_filetype("hare", "shiftwidth", 0)
indent_filetype("hare", "softtabstop", 0)
