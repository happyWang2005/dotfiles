return {
  -- coc.nvim - 在 .c 和 .h 文件时启用
  {
    "neoclide/coc.nvim",
    ft = { "c", "cpp" },
    branch = "release",
    lazy = true,
    config = function()
      -- coc.nvim 基本配置
      vim.g.coc_global_extensions = {
        "coc-clangd",  -- C/C++ 语言服务器
        "coc-snippets", -- 代码片段
      }

      -- 禁用 coc 的自动补全，使用 nvim-cmp 作为补全前端
      vim.g.coc_disable_startup_warning = 1

      -- 在 .c 和 .h 文件打开时启用 coc.nvim
      vim.api.nvim_create_autocmd("BufEnter", {
        pattern = { "*.c", "*.h" },
        callback = function()
          if vim.fn.exists(":CocInfo") > 0 then
            print("coc.nvim 已启用 (C/C++ 语言)")
          end
        end,
      })

      -- coc.nvim 键位绑定
      local opts = { silent = true, noremap = true, expr = true, replace_keycodes = false }

      -- Tab 键导航补全菜单
      vim.keymap.set("i", "<TAB>", [[coc#pum#visible() ? coc#pum#next(1) : "\<TAB>"]], opts)
      vim.keymap.set("i", "<S-TAB>", [[coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"]], opts)

      -- 回车键确认补全
      vim.keymap.set("i", "<cr>", [[coc#pum#visible() ? coc#pum#confirm() : "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"]], opts)

      -- 使用 Ctrl+空格 触发补全
      vim.keymap.set("i", "<C-space>", "coc#refresh()", { silent = true, expr = true })

      -- 跳转到定义
      vim.keymap.set("n", "gd", "<Plug>(coc-definition)", { silent = true })
      vim.keymap.set("n", "gy", "<Plug>(coc-type-definition)", { silent = true })
      vim.keymap.set("n", "gi", "<Plug>(coc-implementation)", { silent = true })
      vim.keymap.set("n", "gr", "<Plug>(coc-references)", { silent = true })

      -- 显示诊断信息
      vim.keymap.set("n", "[d", "<Plug>(coc-diagnostic-prev)", { silent = true })
      vim.keymap.set("n", "]d", "<Plug>(coc-diagnostic-next)", { silent = true })
      vim.keymap.set("n", "<leader>cd", "<Plug>(coc-diagnostic-info)", { silent = true, desc = "显示诊断信息" })

      -- 重命名符号
      vim.keymap.set("n", "<leader>cr", "<Plug>(coc-rename)", { silent = true, desc = "重命名符号" })

      -- 格式化代码
      vim.keymap.set("n", "<leader>cf", "<Plug>(coc-format)", { silent = true, desc = "格式化代码" })

      -- 代码操作
      vim.keymap.set("n", "<leader>ca", "<Plug>(coc-codeaction-cursor)", { silent = true, desc = "代码操作" })
      vim.keymap.set("x", "<leader>ca", "<Plug>(coc-codeaction-selected)", { silent = true, desc = "代码操作 (选中)" })

      -- 显示文档
      function _G.show_docs()
        local cw = vim.fn.expand('<cword>')
        if vim.fn.index({ 'vim', 'help' }, vim.bo.filetype) >= 0 then
          vim.api.nvim_command('h ' .. cw)
        elseif vim.api.nvim_eval('coc#rpc#ready()') then
          vim.fn.CocActionAsync('doHover')
        else
          vim.api.nvim_command('!' .. vim.o.keywordprg .. ' ' .. cw)
        end
      end
      vim.keymap.set("n", "K", '<CMD>lua _G.show_docs()<CR>', { silent = true, desc = "显示文档" })

      -- 模拟 vim.lsp.buf.references() 的行为
      function _G.vim_lsp_buf_references()
        if vim.api.nvim_eval('coc#rpc#ready()') then
          vim.fn.CocActionAsync('jumpReferences')
        else
          vim.notify("coc.nvim 未就绪", vim.log.levels.ERROR)
        end
      end

      -- 模拟 vim.lsp.buf.definition() 的行为
      function _G.vim_lsp_buf_definition()
        if vim.api.nvim_eval('coc#rpc#ready()') then
          vim.fn.CocActionAsync('jumpDefinition')
        else
          vim.notify("coc.nvim 未就绪", vim.log.levels.ERROR)
        end
      end

      -- 模拟 vim.lsp.buf.implementation() 的行为
      function _G.vim_lsp_buf_implementation()
        if vim.api.nvim_eval('coc#rpc#ready()') then
          vim.fn.CocActionAsync('jumpImplementation')
        else
          vim.notify("coc.nvim 未就绪", vim.log.levels.ERROR)
        end
      end

      -- 模拟 vim.lsp.buf.type_definition() 的行为
      function _G.vim_lsp_buf_type_definition()
        if vim.api.nvim_eval('coc#rpc#ready()') then
          vim.fn.CocActionAsync('jumpTypeDefinition')
        else
          vim.notify("coc.nvim 未就绪", vim.log.levels.ERROR)
        end
      end

      -- 模拟 vim.lsp.buf.hover() 的行为
      function _G.vim_lsp_buf_hover()
        if vim.api.nvim_eval('coc#rpc#ready()') then
          vim.fn.CocActionAsync('doHover')
        else
          vim.notify("coc.nvim 未就绪", vim.log.levels.ERROR)
        end
      end

      -- 模拟 vim.lsp.buf.rename() 的行为
      function _G.vim_lsp_buf_rename(new_name)
        if vim.api.nvim_eval('coc#rpc#ready()') then
          vim.fn.CocActionAsync('rename', new_name)
        else
          vim.notify("coc.nvim 未就绪", vim.log.levels.ERROR)
        end
      end

      -- 模拟 vim.lsp 模块
      if not vim.lsp then
        vim.lsp = {}
      end
      if not vim.lsp.buf then
        vim.lsp.buf = {}
      end

      -- 兼容 vim.lsp.buf 常用函数
      vim.lsp.buf.references = _G.vim_lsp_buf_references
      vim.lsp.buf.definition = _G.vim_lsp_buf_definition
      vim.lsp.buf.implementation = _G.vim_lsp_buf_implementation
      vim.lsp.buf.type_definition = _G.vim_lsp_buf_type_definition
      vim.lsp.buf.hover = _G.vim_lsp_buf_hover
      vim.lsp.buf.rename = _G.vim_lsp_buf_rename
    end,
  },
}