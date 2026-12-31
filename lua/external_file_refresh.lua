local M = {}

local timer
local ticks = 0
local checks = 0
local last_tick
local last_error
local activity = "Waiting for the first check"

local function check_visible_files()
  ticks = ticks + 1
  last_tick = os.time()

  if vim.fn.mode() ~= "n" or vim.fn.getcmdwintype() ~= "" then
    activity = "Waiting for Normal mode"
    return
  end

  local seen = {}
  local checked = 0
  local modified = 0

  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    local buf = vim.api.nvim_win_get_buf(win)

    if not seen[buf] then
      seen[buf] = true
      local options = vim.bo[buf]

      if options.buftype == "" and vim.api.nvim_buf_get_name(buf) ~= "" then
        if options.modified then
          modified = modified + 1
        else
          vim.cmd("checktime " .. buf)
          checked = checked + 1
          checks = checks + 1
        end
      end
    end
  end

  activity = string.format("Checked %d visible file(s); skipped %d with unsaved edits", checked, modified)
end

function M.status()
  local info = timer and vim.fn.timer_info(timer) or {}

  return {
    active = #info > 0 and info[1].paused == 0,
    interval_ms = 1000,
    ticks = ticks,
    checks = checks,
    seconds_since_tick = last_tick and os.time() - last_tick or nil,
    activity = activity,
    last_error = last_error,
  }
end

local function show_status()
  vim.notify(vim.inspect(M.status()), vim.log.levels.INFO, { title = "External file refresh" })
end

function M.setup()
  if timer then vim.fn.timer_stop(timer) end

  timer = vim.fn.timer_start(1000, function()
    local ok, err = pcall(check_visible_files)

    if not ok then
      activity = "Refresh check failed"
      if last_error ~= tostring(err) then
        vim.notify("External file refresh: " .. tostring(err), vim.log.levels.ERROR)
      end
      last_error = tostring(err)
    else
      last_error = nil
    end
  end, { ["repeat"] = -1 })

  if timer == -1 then error "External file refresh: could not start timer" end

  vim.api.nvim_create_user_command("ExternalFileRefreshStatus", show_status, {
    desc = "Show external file refresh heartbeat and check status",
    force = true,
  })

  vim.api.nvim_create_autocmd("VimLeavePre", {
    group = vim.api.nvim_create_augroup("external_file_refresh", { clear = true }),
    -- stylua: ignore
    callback = function()
      vim.fn.timer_stop(timer)
    end,
  })
end

return M
