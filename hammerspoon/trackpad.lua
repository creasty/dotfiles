-- Clicks of the trackpad with three and four fingers, as keys: the key goes down and up with the click, which the apps
-- don't get
local key = require('keycodes')
local events = require('events')

local M = {}

local types = hs.eventtap.event.types

-- The events to hand to M.handle
M.types = {
  types.gesture,
  types.leftMouseDown, types.leftMouseDragged, types.leftMouseUp,
  types.rightMouseDown, types.rightMouseDragged, types.rightMouseUp,
}

-- The keys, by the number of fingers
local keys = {
  [3] = { code = key.fn, mods = { 'fn' } },
  [4] = { code = key.enter },
}

-- The fingers on the trackpad, which a click doesn't tell
local fingers = 0

-- The key a click holds down
local held

-- Posted, not emitted: Typeless gets Fn from an event tap of its own, which may come before this one
local function press(k) events.post(events.key_event(k.code, true, k.mods)) end
local function release(k) events.post(events.key_event(k.code, false)) end

local function count_fingers(event)
  local count = 0
  for _, touch in ipairs(event:getTouches() or {}) do
    if touch.touching then count = count + 1 end
  end
  return count
end

function M.reset()
  if held then release(held) end
  held = nil
end

-- Handles an event of M.types: returns whether to swallow it
function M.handle(event)
  local type = event:getType()
  if type == types.gesture then
    -- Pinches, rotations and the click's pressure come as gestures too, without the touches
    if event:getType(true) == types.gesture then fingers = count_fingers(event) end
    return false
  end

  if type == types.leftMouseDown or type == types.rightMouseDown then
    M.reset()
    held = keys[fingers]
    if held then press(held) end
    return held ~= nil
  end

  local swallow = held ~= nil
  if type == types.leftMouseUp or type == types.rightMouseUp then M.reset() end
  return swallow
end

return M
