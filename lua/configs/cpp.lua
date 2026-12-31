local M = {}

local state = {
  root = nil,
  args = {},
  programs = {},
  run = nil,
  building = false,
}

local errorformat = table.concat({
  "%f:%l:%c: fatal %trror: %m",
  "%f:%l:%c: %trror: %m",
  "%f:%l:%c: %tarning: %m",
  "%f:%l:%c: %tote: %m",
}, ",")

local function project_root()
  return vim.fs.root(0, "Makefile") or state.root or vim.fn.getcwd()
end

local function split_args(str)
  local args, current, quote = {}, nil, nil
  for ch in str:gmatch "." do
    if quote then
      if ch == quote then
        quote = nil
      else
        current = current .. ch
      end
    elseif ch == '"' or ch == "'" then
      quote = ch
      current = current or ""
    elseif ch:match "%s" then
      if current then
        table.insert(args, current)
        current = nil
      end
    else
      current = (current or "") .. ch
    end
  end
  if current then
    table.insert(args, current)
  end
  return args
end

local function fill_quickfix(lines, failed)
  local items = vim.tbl_filter(function(item)
    return item.valid == 1
  end, vim.fn.getqflist({ lines = lines, efm = errorformat }).items)

  if #items == 0 and failed then
    items = vim.tbl_map(function(line)
      return { text = line }
    end, lines)
  end

  vim.fn.setqflist({}, " ", { title = "make build", items = items })
  return #items
end

function M.build(on_success)
  if state.building then
    vim.notify("make build is already running", vim.log.levels.WARN)
    return
  end

  local root = project_root()
  state.root = root
  state.building = true
  vim.cmd "silent! wall"
  vim.notify "make build..."

  vim.system(
    { "make", "build", "CMAKE_ARGS=-DCMAKE_BUILD_TYPE=Debug" },
    { cwd = root, text = true },
    vim.schedule_wrap(function(result)
      state.building = false
      local lines = vim.split((result.stdout or "") .. "\n" .. (result.stderr or ""), "\n", { trimempty = true })
      local failed = result.code ~= 0
      local count = fill_quickfix(lines, failed)

      if failed then
        vim.notify("Build failed", vim.log.levels.ERROR)
        vim.cmd "botright copen"
        return
      end

      vim.notify(count > 0 and ("Build succeeded with " .. count .. " warnings (see quickfix)") or "Build succeeded")
      if on_success then
        on_success(root)
      end
    end)
  )
end

local function program_candidates(root)
  local build_dir = root .. "/build"
  local candidates = {}
  if vim.fn.isdirectory(build_dir) == 0 then
    return candidates
  end
  for name, kind in vim.fs.dir(build_dir) do
    local path = build_dir .. "/" .. name
    if kind == "file" and not name:find "test" and vim.fn.executable(path) == 1 then
      table.insert(candidates, path)
    end
  end
  table.sort(candidates)
  return candidates
end

local function pick_program(root, callback)
  local saved = state.programs[root]
  if saved and vim.fn.executable(saved) == 1 then
    return callback(saved)
  end

  local candidates = program_candidates(root)
  if #candidates == 0 then
    vim.notify("No executable found in " .. root .. "/build", vim.log.levels.ERROR)
    return callback(nil)
  end

  local function choose(path)
    if path then
      state.programs[root] = path
    end
    callback(path)
  end

  if #candidates == 1 then
    return choose(candidates[1])
  end

  vim.ui.select(candidates, {
    prompt = "Program to run",
    format_item = function(path)
      return vim.fn.fnamemodify(path, ":t")
    end,
  }, choose)
end

function M.stop()
  local run = state.run
  state.run = nil
  if not run then
    return
  end
  vim.fn.jobstop(run.job)
  vim.fn.jobwait({ run.job }, 3000)
  if vim.api.nvim_buf_is_valid(run.buf) then
    vim.api.nvim_buf_delete(run.buf, { force = true })
  end
end

local function start_program(root, program)
  M.stop()
  local previous_win = vim.api.nvim_get_current_win()
  vim.cmd "botright 12new"
  local buf = vim.api.nvim_get_current_buf()
  local job = vim.fn.jobstart(vim.list_extend({ program }, state.args), { term = true, cwd = root })
  state.run = { buf = buf, job = job }
  vim.api.nvim_set_current_win(previous_win)
end

function M.run()
  M.build(function(root)
    pick_program(root, function(program)
      if program then
        start_program(root, program)
      end
    end)
  end)
end

local function launch_config(root, program)
  return {
    name = "Launch " .. vim.fn.fnamemodify(program, ":t"),
    type = "lldb",
    request = "launch",
    program = program,
    args = vim.deepcopy(state.args),
    cwd = root,
    stopOnEntry = false,
  }
end

function M.debug()
  M.build(function(root)
    pick_program(root, function(program)
      if program then
        M.stop()
        require("dap").run(launch_config(root, program))
      end
    end)
  end)
end

local function lldb_dap_path()
  local path = vim.fn.exepath "lldb-dap"
  if path ~= "" then
    return path
  end
  local result = vim.system({ "xcrun", "-f", "lldb-dap" }, { text = true }):wait()
  if result.code == 0 then
    return vim.trim(result.stdout)
  end
  return "lldb-dap"
end

function M.setup_dap(dap)
  dap.adapters.lldb = {
    type = "executable",
    command = lldb_dap_path(),
    name = "lldb",
  }

  local launch = {
    name = "Launch program (lldb)",
    type = "lldb",
    request = "launch",
    program = function()
      local root = project_root()
      return coroutine.create(function(dap_co)
        pick_program(root, function(program)
          coroutine.resume(dap_co, program or dap.ABORT)
        end)
      end)
    end,
    args = function()
      return vim.deepcopy(state.args)
    end,
    cwd = project_root,
    stopOnEntry = false,
  }

  dap.configurations.cpp = { launch }
  dap.configurations.c = { launch }
end

local function set_args_from(opts)
  if opts.args ~= "" then
    state.args = split_args(opts.args)
  end
end

function M.setup()
  local command = vim.api.nvim_create_user_command

  command("CppBuild", function()
    M.build()
  end, { desc = "make build, errors to quickfix" })

  command("CppRun", function(opts)
    set_args_from(opts)
    M.run()
  end, { nargs = "*", desc = "Build and (re)start the program; args are remembered" })

  command("CppDebug", function(opts)
    set_args_from(opts)
    M.debug()
  end, { nargs = "*", desc = "Build and start the program under lldb; args are remembered" })

  command("CppStop", M.stop, { desc = "Stop the running program" })

  command("CppArgs", function(opts)
    state.args = split_args(opts.args)
    vim.notify("Program args: " .. (opts.args ~= "" and opts.args or "<none>"))
  end, { nargs = "*", desc = "Set program args (empty clears)" })

  local map = vim.keymap.set
  map("n", "<leader>mb", M.build, { desc = "C++ build (make build)" })
  map("n", "<leader>mr", M.run, { desc = "C++ build and run" })
  map("n", "<leader>ms", M.stop, { desc = "C++ stop program" })
  map("n", "<leader>md", M.debug, { desc = "C++ build and debug (lldb)" })
end

return M
