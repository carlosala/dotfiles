-- Seamless Ctrl+hjkl navigation between nvim splits and kitty windows.
-- kitty.conf only forwards these keys to us while the IS_VIM user var is set.
if not vim.env.KITTY_WINDOW_ID then
  return
end

local function kitty(args)
  return vim.system(vim.list_extend({ "kitten", "@" }, args))
end

local function set_is_vim(value)
  return kitty({ "set-user-vars", "IS_VIM=" .. tostring(value) })
end

set_is_vim(true)
local group = vim.api.nvim_create_augroup("carlosala-kitty", { clear = true })
vim.api.nvim_create_autocmd("VimResume", {
  group = group,
  callback = function()
    set_is_vim(true)
  end,
})
vim.api.nvim_create_autocmd({ "VimLeavePre", "VimSuspend" }, {
  group = group,
  -- wait, otherwise nvim may exit/suspend before kitty gets the update
  callback = function()
    set_is_vim(false):wait(1000)
  end,
})

local neighbor = { h = "left", j = "bottom", k = "top", l = "right" }

for key, side in pairs(neighbor) do
  vim.keymap.set({ "n", "i", "v", "c" }, "<C-" .. key .. ">", function()
    local win = vim.api.nvim_get_current_win()
    -- wincmd ignores direction inside floats, so go straight to kitty from them
    if vim.api.nvim_win_get_config(win).relative == "" then
      pcall(vim.cmd.wincmd, key) -- fails in the cmdline window
      if vim.api.nvim_get_current_win() ~= win then
        return
      end
    end
    kitty({ "focus-window", "--match", "neighbor:" .. side })
  end, { silent = true, desc = "Navigate " .. side .. " (nvim/kitty)" })
end
