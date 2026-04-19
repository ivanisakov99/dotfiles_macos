local M = {}

local function run_command(command, opts)
  local parts = vim.split(command, " ")
  local args = {}
  local cmd = parts[1]
  if not opts then
    opts = {}
  end

  for i, part in ipairs(parts) do
    if i > 1 then
      table.insert(args, part)
    end
  end

  if opts.notify then
    vim.notify("Running " .. command, vim.log.levels.DEBUG)
  end

  local results = {}
  require("plenary.job")
    :new({
      command = cmd,
      args = args,
      on_exit = function(job, return_code)
        results.return_code = return_code
        results.stdout_lines = job:result()
        results.stderr_lines = job:stderr_result()
      end,
    })
    :sync(opts.wait_timeout)

  results.stdout = vim.fn.join(results.stdout_lines, "")
  results.stderr = vim.fn.join(results.stderr_lines, "")

  if results.return_code ~= 0 then
    vim.notify(
      command .. ", stderr:\n" .. results.stderr,
      vim.log.levels.ERROR,
      { title = cmd .. " returned " .. results.return_code }
    )
  end

  return results
end

M.run_command = run_command

---@param on_attach fun(client, buffer)
function M.on_attach(on_attach)
  vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
      local buffer = args.buf ---@type number
      local client = vim.lsp.get_client_by_id(args.data.client_id)
      on_attach(client, buffer)
    end,
  })
end

return M
