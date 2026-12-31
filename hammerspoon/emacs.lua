-- Emacs mode
local key = require('keycodes')
local events = require('events')

local M = {}

local function set(list)
  local t = {}
  for _, v in ipairs(list) do t[v] = true end
  return t
end

-- Apps that keep their own Ctrl-C: terminals and Vim
local escape_key_disabled_apps = set({
  'com.apple.Terminal',
  'net.sourceforge.iTerm',
  'com.googlecode.iterm2',
  'co.zeit.hyperterm',
  'co.zeit.hyper',
  'io.alacritty',
  'org.alacritty',
  'net.kovidgoyal.kitty',
  'com.mitchellh.ghostty',
  'com.ident.goneovim',
  'com.qvacua.VimR',
})

-- Apps that keep their own Emacs keys
local all_cursor_keys_disabled_apps = set({
  -- Eclipse
  'org.eclipse.eclipse',
  'org.eclipse.platform.ide',
  'org.eclipse.sdk.ide',
  'com.springsource.sts',
  'org.springsource.sts.ide',

  -- Emacs
  'org.gnu.Emacs',
  'org.gnu.AquamacsEmacs',
  'org.gnu.Aquamacs',
  'org.pqrs.unknownapp.conkeror',

  -- Remote desktops
  'com.microsoft.rdc',
  'com.microsoft.rdc.mac',
  'com.microsoft.rdc.osx.beta',
  'net.sf.cord',
  'com.thinomenon.RemoteDesktopConnection',
  'com.itap-mobile.qmote',
  'com.nulana.remotixmac',
  'com.p5sys.jump.mac.viewer',
  'com.p5sys.jump.mac.viewer.web',
  'com.vmware.horizon',
  'com.2X.Client.Mac',
  'karabiner.remotedesktop.microsoft',
  'karabiner.remotedesktop',

  -- Terminals
  'com.apple.Terminal',
  'iTerm',
  'net.sourceforge.iTerm',
  'com.googlecode.iterm2',
  'co.zeit.hyperterm',
  'co.zeit.hyper',
  'io.alacritty',
  'org.alacritty',
  'net.kovidgoyal.kitty',
  'com.mitchellh.ghostty',

  -- Vim
  'org.vim.MacVim',
  'com.ident.goneovim',
  'com.qvacua.VimR',

  -- Virtual machines
  'com.vmware.fusion',
  'com.vmware.view',
  'com.parallels.desktop',
  'com.parallels.vm',
  'com.parallels.desktop.console',
  'org.virtualbox.app.VirtualBoxVM',

  -- VS Code
  'com.microsoft.VSCode',

  -- X11
  'org.x.X11',
  'com.apple.x11',
  'org.macosforge.xquartz.X11',
  'org.macports.X11',
})

-- Ctrl-<key> to key: `mods` added to it; `shift`: Shift-Ctrl-<key> too, adding Shift
local emacs_keys = {
  [key.c] = { to = key.escape },
  [key.d] = { to = key.forward_delete },
  [key.h] = { to = key.backspace },
  [key.j] = { to = key.enter },
  [key.p] = { to = key.up, shift = true },
  [key.n] = { to = key.down, shift = true },
  [key.b] = { to = key.left, shift = true },
  [key.f] = { to = key.right, shift = true },
  [key.a] = { to = key.left, mods = { 'cmd' }, shift = true }, -- beginning of line
  [key.e] = { to = key.right, mods = { 'cmd' }, shift = true }, -- end of line
}

local function frontmost_app()
  local app = hs.application.frontmostApplication()
  return app and app:bundleID()
end

-- The key of emacs_keys that Ctrl-<key> is with these modifiers in the frontmost app, if any
local function find(code, flags)
  if flags.alt or flags.cmd or not flags.ctrl then return nil end
  local emacs = emacs_keys[code]
  if not emacs or (flags.shift and not emacs.shift) then return nil end
  local disabled_apps = code == key.c and escape_key_disabled_apps or all_cursor_keys_disabled_apps
  if disabled_apps[frontmost_app()] then return nil end
  return emacs
end

-- The keys of emacs_keys held down, by the code of the key that pressed them: its repeats and its release go to them,
-- whatever the modifiers and the frontmost app are by then
local held = {}

local function emit(emacs, is_down, flags)
  local mods = { table.unpack(emacs.mods or {}) }
  if flags.shift and emacs.shift then table.insert(mods, 'shift') end
  events.emit(events.key_event(emacs.to, is_down, mods))
end

local function release(code, flags)
  local emacs = held[code]
  held[code] = nil
  emit(emacs, false, flags)
end

-- Lets go of the keys held
function M.reset()
  for code in pairs(held) do release(code, {}) end
end

-- Handles a key the super keys let through: returns whether to swallow it
function M.remap(code, is_down, is_repeat, flags)
  if is_down and not is_repeat then
    -- Pressed anew, as its release went unseen (e.g. while secure input was on)
    if held[code] then release(code, flags) end
    held[code] = find(code, flags)
  end

  if not held[code] then return false end
  if is_down then
    emit(held[code], true, flags)
  else
    release(code, flags)
  end
  return true
end

return M
