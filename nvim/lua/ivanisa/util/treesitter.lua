local M = {}

M._installed = nil ---@type table<string, boolean>?
M._queries = {} ---@type table<string, boolean>

function M.get_installed(update)
  if M._installed == nil then
    M._installed = {}
    for _, lang in ipairs(require("nvim-treesitter").get_available(2)) do
      M._installed[lang] = false
    end
  end

  if update then
    for _, lang in ipairs(require("nvim-treesitter").get_installed("parsers")) do
      M._installed[lang] = true
    end
  end

  return M._installed
end

---@param lang string
---@param query string
function M.supports_query(lang, query)
  local key = lang .. ":" .. query
  if M._queries[key] == nil then
    M._queries[key] = vim.treesitter.query.get(lang, query) ~= nil
  end
  return M._queries[key]
end

function M.available(ft)
  local lang = vim.treesitter.language.get_lang(ft)
  return lang and M._installed[lang] ~= nil
end

function M.is_installed(lang)
  if lang == nil or M.get_installed()[lang] ~= true then
    return false
  end
  return true
end

local _defaults = {}

function M.set_option(option, value)
  local l = vim.api.nvim_get_option_value(option, { scope = "local" })
  local g = vim.api.nvim_get_option_value(option, { scope = "global" })

  _defaults[("%s=%s"):format(option, value)] = true
  local key = ("%s=%s"):format(option, l)

  if l ~= g and not _defaults[key] then
    -- Option does not match global and is not a default value
    -- Check if it was set by a script in $VIMRUNTIME
    local info = vim.api.nvim_get_option_info2(option, { scope = "local" })
    ---@param e vim.fn.getscriptinfo.ret
    local scriptinfo = vim.tbl_filter(function(e)
      return e.sid == info.last_set_sid
    end, vim.fn.getscriptinfo())
    local by_rtp = #scriptinfo == 1 and vim.startswith(scriptinfo[1].name, vim.fn.expand("$VIMRUNTIME"))
    if not by_rtp then
      -- Changed by a plug-in
      return false
    end
  end

  vim.api.nvim_set_option_value(option, value, { scope = "local" })
  return true
end

return M
