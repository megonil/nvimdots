vim.api.nvim_create_autocmd("SwapExists", {
	callback = function()
		vim.v.swapchoice = "e" -- automatically choose "Edit anyway"
	end
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local bufnr = args.buf
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if not client then return end

		local map_opts = { buffer = bufnr, silent = true }

		vim.keymap.set("n", "gd", vim.lsp.buf.definition, map_opts)
		vim.keymap.set("n", "K", vim.lsp.buf.hover, map_opts)
		vim.keymap.set("n", "<leader>vws", vim.lsp.buf.workspace_symbol, map_opts)
		vim.keymap.set("n", "<leader>vd", vim.diagnostic.open_float, map_opts)

		vim.keymap.set("n", "<M-k>", function()
			vim.diagnostic.jump({
				count = 1,
				on_jump = function(diagnostic, current_bufnr)
					if diagnostic then
						vim.diagnostic.open_float(current_bufnr, { focus = false })
					end
				end,
			})
		end, { silent = true, buffer = bufnr })

		vim.keymap.set("n", "<M-j>", function()
			vim.diagnostic.jump({
				count = -1,
				on_jump = function(diagnostic, current_bufnr)
					if diagnostic then
						vim.diagnostic.open_float(current_bufnr, { focus = false })
					end
				end,
			})
		end, { silent = true, buffer = bufnr })

		vim.keymap.set("n", "<C-.>", vim.lsp.buf.code_action, map_opts)
		vim.keymap.set("n", "<C-R>", vim.lsp.buf.references, map_opts)
		vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename, map_opts)
		vim.keymap.set("n", "<leader>U", vim.lsp.buf.signature_help, map_opts)

		if client.server_capabilities.documentFormattingProvider then
			vim.api.nvim_create_autocmd("BufWritePre", {
				buffer = bufnr,
				callback = function()
					vim.lsp.buf.format({ bufnr = bufnr })
				end,
			})
		end

		if client.server_capabilities.inlayHintProvider then
			vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
		end
	end,
})

vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
