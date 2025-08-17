--[[
Atlantic Security API - Lua Examples
This file shows two ways of calling the API:
1. Using the direct endpoint (e.g., /api/users/ban)
2. Using the generic /actions endpoint
]]

local http = require("gamesense/http")

-- Shared authentication headers
local headers = {
  ["Content-Type"] = "application/json",
  ["api-key"] = "your_api_key",
  ["project-name"] = "your_project_name"
}

------------------------------------------------------
-- Example 1: Direct Endpoint (/api/users/ban)
------------------------------------------------------

-- Request body for banning a user
local direct_body = json.stringify({
  username = "user2" -- The user you want to ban
})

http.post("https://backend.atlanticlua.top/api/users/ban", {
  headers = headers,
  body = direct_body
}, function(success, response)
  if not success then
    print("[Direct] Request failed")
    return
  end

  print("[Direct] Response:", response.body)
end)

------------------------------------------------------
-- Example 2: Generic /actions Endpoint
------------------------------------------------------

-- Request body for the same ban action, but using /actions
local actions_body = json.stringify({
  username = "user2", -- The user you want to ban
  action = "ban"      -- Action name (e.g., "ban", "unban", "hwid_reset", etc.)
})

http.post("https://backend.atlanticlua.top/actions", {
  headers = headers,
  body = actions_body
}, function(success, response)
  if not success then
    print("[Actions] Request failed")
    return
  end

  print("[Actions] Response:", response.body)
end)
