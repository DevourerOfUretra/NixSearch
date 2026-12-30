local BUILD_INTERVAL_MS = 10 * 60 * 1000
local lastBuildAttempt = 0

local function showHint(text, title)
  launcher.setResults(text, { { id = "hint", title = title, glyph = "info-circle" } })
end

local function readLog(path)
  local raw = noctalia.readFile(path)
  if not raw then
    return nil
  end
  local errors = {}
  for line in string.gmatch(raw, "[^\n]+") do
    local lower = string.lower(line)
    if string.find(lower, "error", 1, true)
      or string.find(lower, "command not found", 1, true)
      or string.find(lower, "not found", 1, true) then
      table.insert(errors, noctalia.string.trim(line))
      if #errors >= 3 then
        break
      end
    end
  end
  if #errors > 0 then
    return table.concat(errors, "\n")
  end
  return nil
end

function onQuery(text)
  local dir, dirErr = noctalia.pluginDataDir()
  if not dir then
    showHint(text, "Data directory error: " .. tostring(dirErr))
    return
  end

  local index = dir .. "/index.tsv"
  local logPath = dir .. "/build.log"

  if not noctalia.fileExists(index) then
    local now = noctalia.nowMs()
    if now - lastBuildAttempt >= BUILD_INTERVAL_MS then
      lastBuildAttempt = now
      local script = noctalia.pluginDir() .. "/build-index.sh"
      noctalia.runAsync({ "bash", script, dir })
    end

    local log = readLog(logPath)
    if log then
      launcher.setResults(text, {
        { id = "error", title = "Index build failed", subtitle = log, glyph = "alert-triangle" },
      })
      return
    end

    showHint(text, "Building index, try your query again a bit later")
    return
  end

  local query = noctalia.string.trim(text)
  if #query < 2 then
    showHint(text, "Type at least 2 characters")
    return
  end

  local script = noctalia.pluginDir() .. "/search.sh"
  noctalia.runAsync({ "bash", script, query, index }, function(result)
    if result.exitCode ~= 0 or result.timedOut then
      local detail = noctalia.string.trim(result.stderr or "")
      showHint(text, detail ~= "" and detail or "Search failed")
      return
    end

    local results = {}
    local lines = {}
    for line in string.gmatch(result.stdout or "", "[^\n]+") do
      table.insert(lines, line)
    end

    local total = #lines
    for i, line in ipairs(lines) do
      local score, _, attr, version, desc = string.match(line, "^(%d+)\t(%d+)\t([^\t]*)\t([^\t]*)\t(.*)$")
      if attr then
        local subtitle
        if version ~= "" and desc ~= "" then
          subtitle = version .. " — " .. desc
        elseif version ~= "" then
          subtitle = version
        elseif desc ~= "" then
          subtitle = desc
        end
        table.insert(results, {
          id = attr,
          title = attr,
          subtitle = subtitle,
          score = total - i + 1,
        })
      end
    end

    if #results == 0 then
      showHint(text, "Nothing found")
    else
      launcher.setResults(text, results)
    end
  end)
end

function onActivate(id)
  local ok = noctalia.copyToClipboard(id, "text/plain")
  if ok then
    noctalia.notify("Copied", id)
  else
    noctalia.notifyError("Failed to copy", id)
  end
end
