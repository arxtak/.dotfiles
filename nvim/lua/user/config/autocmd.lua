vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.hl.on_yank({ higroup = "Visual", timeout = 150 })

        local ev = vim.v.event
        if ev.operator == "y" and ev.regname == "" then
            vim.fn.setreg("+", ev.regcontents, ev.regtype)
        end
    end,
})
