local kbTypeProp = hs.eventtap.event.properties.keyboardEventKeyboardType
local repeatProp = hs.eventtap.event.properties.keyboardEventAutorepeat

----------------------------------------------------------------
-- Keyboards
----------------------------------------------------------------
local Keyboard = {
  BUILT_IN = 92,
  EXTERNAL = 41,
}

-- Which physical modifiers make up "hyper" on each keyboard
local HYPER = {
  [Keyboard.BUILT_IN] = { alt = true },
  [Keyboard.EXTERNAL] = { ctrl = true, alt = true, cmd = true },
}

-- Unknown keyboards fall back to the external keyboard's hyper
local DEFAULT_HYPER = HYPER[Keyboard.EXTERNAL]

----------------------------------------------------------------
-- Binding table, keyed by logical modifier + key
-- logical modifiers: "hyper", "hyperShift", "none"
----------------------------------------------------------------
local bindings = {}

local function bind(logicalMod, key, fn, allowRepeat)
  bindings[logicalMod .. ":" .. key:lower()] = { fn = fn, allowRepeat = allowRepeat }
end

-- Translate the physical modifiers into a logical one for this keyboard
local function logicalMod(kbType, flags)
  if not (flags.ctrl or flags.alt or flags.cmd or flags.shift) then
    return "none"
  end

  local hyper = HYPER[kbType] or DEFAULT_HYPER
  if
    (flags.ctrl or false) == (hyper.ctrl or false)
    and (flags.alt or false) == (hyper.alt or false)
    and (flags.cmd or false) == (hyper.cmd or false)
  then
    return flags.shift and "hyperShift" or "hyper"
  end

  return nil
end

keyboardTap = hs.eventtap
  .new({ hs.eventtap.event.types.keyDown }, function(e)
    local keyName = hs.keycodes.map[e:getKeyCode()]
    if not keyName then
      return false
    end

    local mod = logicalMod(e:getProperty(kbTypeProp), e:getFlags())
    if not mod then
      return false
    end

    local b = bindings[mod .. ":" .. keyName]
    if not b then
      return false
    end

    -- swallow auto-repeats unless the binding wants them
    if e:getProperty(repeatProp) ~= 0 and not b.allowRepeat then
      return true
    end

    b.fn()
    return true -- consume the keystroke
  end)
  :start()

keyboardTapWatchdog = hs.timer.doEvery(10, function()
  if not keyboardTap:isEnabled() then
    keyboardTap:start()
  end
end)

----------------------------------------------------------------
-- Helpers
----------------------------------------------------------------
local function app(bundleID)
  return function()
    hs.application.launchOrFocusByBundleID(bundleID)
  end
end

local function sysKey(name)
  return function()
    hs.eventtap.event.newSystemKeyEvent(name, true):post()
    hs.eventtap.event.newSystemKeyEvent(name, false):post()
  end
end

local GHOSTTY = "com.mitchellh.ghostty"
local YAZI = "/etc/profiles/per-user/kuglee/bin/yazi"

local function isYazi(win)
  return (win:title() or ""):lower():match "^%s*yazi" ~= nil
end

local function openGhostty()
  local running = hs.application.applicationsForBundleID(GHOSTTY)[1]
  if running then
    running:activate()
    running:selectMenuItem { "File", "New Window" }
  else
    hs.application.launchOrFocusByBundleID(GHOSTTY)
  end
end

local function openYazi()
  hs.task.new("/usr/bin/open", nil, { "-na", "Ghostty", "--args", "-e", YAZI }):start()
end

-- Focus a matching Ghostty window, cycle if already on one, open one if none
local function focusGhostty(wantYazi)
  local matches = {}
  for _, instance in ipairs(hs.application.applicationsForBundleID(GHOSTTY)) do
    for _, win in ipairs(instance:allWindows()) do
      if win:isStandard() and isYazi(win) == wantYazi then
        table.insert(matches, win)
      end
    end
  end

  if #matches == 0 then
    if wantYazi then
      openYazi()
    else
      openGhostty()
    end
    return
  end

  table.sort(matches, function(a, b)
    return a:id() < b:id()
  end)

  local target = matches[1]
  local focused = hs.window.focusedWindow()
  for i, win in ipairs(matches) do
    if focused and win:id() == focused:id() then
      target = matches[i % #matches + 1]
    end
  end

  if target:isMinimized() then
    target:unminimize()
  end
  target:focus()
end

-- Deferred so the window lookup doesn't block the event tap
local function ghostty(wantYazi)
  return function()
    hs.timer.doAfter(0, function()
      focusGhostty(wantYazi)
    end)
  end
end

----------------------------------------------------------------
-- App launchers
----------------------------------------------------------------
bind("hyper", "B", app "com.brave.browser")
bind("hyperShift", "B", app "com.apple.safari")

bind("hyper", "C", function()
  hs.application.launchOrFocus "Facebook"
end)

bind("hyper", "E", ghostty(false))
bind("hyper", "Return", ghostty(false))

bind("hyperShift", "E", app "com.jetbrains.intellij")
bind("hyper", "I", app "com.jetbrains.intellij")

bind("hyper", "F", ghostty(true))
bind("hyperShift", "F", app "com.binarynights.forklift")

bind("hyper", "M", app "com.apple.music")
bind("hyperShift", "M", app "com.apple.mail")

bind("hyper", "N", app "com.apple.notes")

bind("hyper", "P", app "com.apple.preview")
bind("hyperShift", "P", app "com.apple.passwords")

bind("hyper", "R", app "com.apple.reminders")
bind("hyper", "S", app "com.apple.dt.devices")
bind("hyper", "X", app "com.apple.dt.xcode")

bind("hyperShift", "R", function()
  hs.reload()
end)

----------------------------------------------------------------
-- Function keys (same on both keyboards)
----------------------------------------------------------------
bind("none", "F4", function()
  hs.osascript.javascript [[
    const app = Application("System Events");
    const appearance = app.appearancePreferences;
    appearance.darkMode = !appearance.darkMode();
  ]]
end)

bind("none", "F5", function()
  hs.eventtap.keyStroke({ "cmd" }, "space")
  hs.eventtap.keyStroke({ "cmd" }, "1")
end)

-- Media keys
bind("none", "F7", sysKey "NX_PREVIOUS")
bind("none", "F8", sysKey "PLAY")
bind("none", "F9", sysKey "NX_NEXT")
bind("none", "F10", sysKey "MUTE")
bind("none", "F11", sysKey "SOUND_DOWN", true)
bind("none", "F12", sysKey "SOUND_UP", true)

bind("none", "F16", function()
  hs.caffeinate.systemSleep()
end)
