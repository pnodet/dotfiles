rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("shift+cmd+k", "session.switch")

local HOME = os.getenv("HOME")
local BREW = "/opt/homebrew/bin/"
local SHELL = "com.superlogical.terminal.shell"

-- "~/git/kayro/clients" -> "kayro/clients"
local function project_name(dir)
  for _, root in ipairs({ HOME .. "/git/", HOME .. "/" }) do
    if dir:sub(1, #root) == root then return dir:sub(#root + 1) end
  end
  return dir
end

local function is_repo(dir)
  local f = io.open(dir .. "/.git", "r")
  if f then f:close() end
  return f ~= nil
end

-- One session per project: go to it if it exists, create it otherwise.
-- Sessions are matched by label, so renaming one detaches it from its project.
rex.action{
  name     = "open_project",
  title    = "Open Project…",
  keywords = "repo git session zoxide",
  args     = { dir = "string?" },
  run      = function(ctx, args)
    local dir = args.dir
    if not dir then
      local r, err = rex.exec({ BREW .. "zoxide", "query", "-l" }, { timeout = 5 })
      if not r then error(err, 0) end
      if not r.ok then error(r.stderr, 0) end
      local items = {}
      for path in r.stdout:gmatch("[^\n]+") do
        if is_repo(path) then
          items[#items + 1] = { id = path, title = project_name(path), icon = "folder" }
        end
      end
      dir = rex.ui.pick{ title = "Open project", placeholder = "Filter projects", items = items }
      if not dir then return end
    end

    local name = project_name(dir)
    local list, err = rex.call("session.list")
    if not list then error(err, 0) end
    local id
    for _, s in ipairs(list.sessions or {}) do
      if s.label == name then id = s.session_id end
    end
    if not id then
      local created, cerr = rex.call("session.create", {
        label = name,
        initial_windows = {
          { layout = rex.layout.block{ flavor = SHELL, options = { cwd = dir } } },
        },
      })
      if not created then error(cerr, 0) end
      id = created.session_id
    end
    rex.client.queue("session.select", { session_id = id })
  end,
}
rex.bind("cmd+o", "open_project")

-- Floating lazygit in the focused pane's folder. Quitting lazygit closes it.
rex.action{
  name  = "lazygit",
  title = "Lazygit",
  run   = function(ctx)
    local pwd, err = rex.block.call("com.superlogical.terminal", "pwd")
    if not pwd then error(err, 0) end
    local _, lerr = rex.session.new_layer{
      bounds = { 0.05, 0.05, 0.9, 0.9 },
      focus  = true,
      layout = rex.layout.block{
        flavor  = SHELL,
        options = { cwd = pwd.pwd, command = { BREW .. "lazygit" } },
      },
    }
    if lerr then error(lerr, 0) end
  end,
}
rex.bind("shift+cmd+l", "lazygit")

-- Reopen nvim after Rex restarts, with its file if it had one under ~.
rex.set("resume.trust.nvim", { command = { "nvim" }, detect = true })
rex.set("resume.trust.nvim-file", { command = { "nvim", rex.match.under(HOME) }, detect = true })
