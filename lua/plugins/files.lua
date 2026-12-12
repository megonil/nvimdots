return {
	{
		"nvim-telescope/telescope.nvim",
		version = "*",
		dependencies = {
			'nvim-lua/plenary.nvim',
			{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
		},
		config = function()
			local builtin = require("telescope.builtin")

			vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
			vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
			vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
			vim.keymap.set('n', '<leader>gg', builtin.git_files, { desc = 'Telescope git files' })
			vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
		end
	},
	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
		config = function()
			local harpoon = require("harpoon")

			-- REQUIRED LOL
			harpoon:setup()

			-- keymaps
			vim.keymap.set("n", "<A-f>", function() harpoon:list():add() end)
			vim.keymap.set("n", "<A-h>", function() harpoon:list():remove() end)
			vim.keymap.set("n", "<A-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

			vim.keymap.set("n", "<C-h>", function() harpoon:list():select(1) end)
			vim.keymap.set("n", "<C-f>", function() harpoon:list():select(2) end)
			vim.keymap.set("n", "<C-g>", function() harpoon:list():select(3) end)

			-- Toggle previous & next buffers stored within Harpoon list
			vim.keymap.set("n", "<Tab>", function() harpoon:list():prev() end)
			vim.keymap.set("n", "<S-Tab>", function() harpoon:list():next() end)


			-- Work with harpoon
			local conf = require("telescope.config").values
			local function toggle_telescope(harpoon_files)
				local file_paths = {}
				for _, item in ipairs(harpoon_files.items) do
					table.insert(file_paths, item.value)
				end

				require("telescope.pickers").new({}, {
					prompt_title = "Harpoon",
					finder = require("telescope.finders").new_table({
						results = file_paths,
					}),
					previewer = conf.file_previewer({}),
					sorter = conf.generic_sorter({}),
				}):find()
			end

			vim.keymap.set("n", "<C-e>", function() toggle_telescope(harpoon:list()) end,
				{ desc = "Open harpoon" })
		end
	},
	{
		"nvim-tree/nvim-tree.lua",
		lazy = false,
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			disable_netrw = true,
			hijack_directories = { enable = true, auto_open = true },
			update_focused_file = { enable = true, update_cwd = true },
			sort = { sorter = "case_sensitive" },
		},

		config = function(_, opts)
			local nvimtree = require("nvim-tree")
			nvimtree.setup(opts)
			local nvimtree_api = nvimtree.api

			local function open_nvim_tree(data)
				if vim.fn.isdirectory(data.file) ~= 1 then return end
				vim.cmd.enew()
				vim.cmd.bw(data.buf)
				vim.cmd.cd(data.file)
				nvimtree_api.tree.open()
			end

			vim.api.nvim_create_autocmd("VimEnter", {
				callback = open_nvim_tree,
			})
		end,

		keys = {
			{ "<C-n>", function() vim.cmd("NvimTreeToggle") end,  mode = "n" },
			{ "<C-f>", function() vim.cmd("NvimTreeFindFile") end },
		},
	},
}
