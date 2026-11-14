local ev = hs.eventtap.event
local types = ev.types
local props = ev.properties
local MAGIC = 424242 -- tags events we post ourselves

CONFIG = {
  minFingers = 3, -- fingers needed for the gesture
  peakWindow = 0.3, -- s: look back this far for the peak finger count at mouse-down
  maxClick = 0.25, -- s: longest press that still counts as a click (taps take ~0.5)
  upFresh = 0.1, -- s: touch data must be this recent at mouse-up
  upFingers = 2, -- fingers that must still be down at mouse-up (real click)
  historyKeep = 0.5, -- s: how long touch samples are remembered
  watchdog = 5, -- s: how often to re-enable taps macOS disabled
  debug = false, -- print what happens on each press
}

-- Keep these global so the taps aren't garbage collected
touchingNow = 0
lastTouchAt = 0
history = {}
pending = nil

touchTap = hs.eventtap.new({ types.gesture }, function(e)
  local touches = e:getTouches() or {}
  if #touches == 0 then
    return false
  end
  local n = 0
  for _, t in ipairs(touches) do
    if t.touching then
      n = n + 1
    end
  end
  local now = hs.timer.secondsSinceEpoch()
  touchingNow = n
  lastTouchAt = now
  table.insert(history, { t = now, n = n })
  while #history > 0 and now - history[1].t > CONFIG.historyKeep do
    table.remove(history, 1)
  end
  return false
end)

local function maxRecent(window)
  local now = hs.timer.secondsSinceEpoch()
  local m = 0
  for _, s in ipairs(history) do
    if now - s.t < window and s.n > m then
      m = s.n
    end
  end
  return m
end

local function post(kind, pos, button)
  local e = ev.newMouseEvent(kind, pos)
  if button then
    e:setProperty(props.mouseEventButtonNumber, button)
  end
  e:setProperty(props.mouseEventClickState, 1)
  e:setProperty(props.eventSourceUserData, MAGIC)
  e:setFlags(hs.eventtap.checkKeyboardModifiers())
  e:post()
end

clickTap = hs.eventtap.new(
  {
    types.leftMouseDown,
    types.leftMouseUp,
    types.leftMouseDragged,
    types.rightMouseDown,
    types.rightMouseUp,
    types.rightMouseDragged,
  },
  function(e)
    if e:getProperty(props.eventSourceUserData) == MAGIC then
      return false
    end
    local t = e:getType()
    local now = hs.timer.secondsSinceEpoch()
    local isDown = t == types.leftMouseDown or t == types.rightMouseDown
    local isUp = t == types.leftMouseUp or t == types.rightMouseUp
    local isDrag = t == types.leftMouseDragged or t == types.rightMouseDragged

    if isDown then
      pending = nil
      local peak = maxRecent(CONFIG.peakWindow)
      if CONFIG.debug then
        print(
          string.format(
            "down: type=%d peak=%d now=%d since=%.3f",
            t,
            peak,
            touchingNow,
            now - lastTouchAt
          )
        )
      end
      if peak >= CONFIG.minFingers then
        pending = { pos = e:location(), t = now, downType = t }
        return true
      end
    elseif isDrag and pending then
      local p = pending
      pending = nil
      post(p.downType, p.pos)
      post(t, e:location())
      return true
    elseif isUp and pending then
      local p = pending
      pending = nil
      local fingersOn = touchingNow >= CONFIG.upFingers and now - lastTouchAt < CONFIG.upFresh
      local quick = now - p.t < CONFIG.maxClick
      if CONFIG.debug then
        print(
          string.format(
            "up: fingersOn=%s quick=%s held=%.3f since=%.3f touching=%d",
            tostring(fingersOn),
            tostring(quick),
            now - p.t,
            now - lastTouchAt,
            touchingNow
          )
        )
      end
      if fingersOn and quick then
        post(types.otherMouseDown, p.pos, 2)
        post(types.otherMouseUp, p.pos, 2)
      end
      return true
    end
    return false
  end
)

touchTap:start()
clickTap:start()

watchdog = hs.timer.doEvery(CONFIG.watchdog, function()
  if not clickTap:isEnabled() then
    clickTap:start()
  end
  if not touchTap:isEnabled() then
    touchTap:start()
  end
end)

-- Escape hatches that work from the keyboard
hs.hotkey.bind({ "ctrl", "alt", "cmd" }, "R", hs.reload)
hs.hotkey.bind({ "ctrl", "alt", "cmd" }, "X", function()
  if clickTap:isEnabled() then
    clickTap:stop()
    touchTap:stop()
    pending = nil
    hs.alert.show "3-finger middle click: OFF"
  else
    clickTap:start()
    touchTap:start()
    hs.alert.show "3-finger middle click: ON"
  end
end)
