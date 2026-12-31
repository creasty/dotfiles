-- emacs.lua: Emacs mode
local fake = require('hs')
local t = require('t')
local it, keys, received = t.it, t.keys, t.received

it('Ctrl-P, N, B and F are the arrow keys, with Shift too', function()
  keys('ctrl+p↓ ctrl+p↑ ctrl+shift+n↓ ctrl+shift+n↑ ctrl+b↓ ctrl+b⟳ ctrl+b↑ ctrl+f↓ ctrl+f↑')
  received('up↓ up↑ shift+down↓ shift+down↑ left↓ left↓ left↑ right↓ right↑')
end)

it('Ctrl-A and E go to the beginning and the end of the line, with Shift too', function()
  keys('ctrl+a↓ ctrl+a↑ ctrl+shift+e↓ ctrl+shift+e↑')
  received('cmd+left↓ cmd+left↑ shift+cmd+right↓ shift+cmd+right↑')
end)

it('Ctrl-D, H and J are Forward Delete, Delete and Return, but not with Shift', function()
  keys('ctrl+d↓ ctrl+d↑ ctrl+h↓ ctrl+h↑ ctrl+j↓ ctrl+j↑ ctrl+shift+h↓ ctrl+shift+h↑')
  received('forwarddelete↓ forwarddelete↑ delete↓ delete↑ return↓ return↑ ctrl+shift+h↓ ctrl+shift+h↑')
end)

it('Ctrl-C is Escape, and Escape passes as it is', function()
  keys('ctrl+c↓ ctrl+c↑ escape↓ escape↑')
  received('escape↓ escape↑ escape↓ escape↑')
end)

it('with Command or Option, Control keys stay', function()
  keys('ctrl+cmd+p↓ ctrl+cmd+p↑ ctrl+alt+c↓ ctrl+alt+c↑ ctrl+shift+c↓ ctrl+shift+c↑')
  received('ctrl+cmd+p↓ ctrl+cmd+p↑ ctrl+alt+c↓ ctrl+alt+c↑ ctrl+shift+c↓ ctrl+shift+c↑')
end)

it('terminals keep Ctrl-C and the Emacs keys', function()
  for _, terminal in ipairs({ 'net.kovidgoyal.kitty', 'org.alacritty', 'com.mitchellh.ghostty' }) do
    fake.front, fake.received = terminal, {}
    keys('ctrl+c↓ ctrl+c↑ ctrl+p↓ ctrl+p↑ ctrl+a↓ ctrl+a↑')
    received('ctrl+c↓ ctrl+c↑ ctrl+p↓ ctrl+p↑ ctrl+a↓ ctrl+a↑')
  end
end)

it('Emacs and VS Code keep the Emacs keys, but Ctrl-C is Escape', function()
  for _, app in ipairs({ 'org.gnu.Emacs', 'com.microsoft.VSCode' }) do
    fake.front, fake.received = app, {}
    keys('ctrl+p↓ ctrl+p↑ ctrl+j↓ ctrl+j↑ ctrl+a↓ ctrl+a↑ ctrl+c↓ ctrl+c↑')
    received('ctrl+p↓ ctrl+p↑ ctrl+j↓ ctrl+j↑ ctrl+a↓ ctrl+a↑ escape↓ escape↑')
  end
end)

--  A key held while what decides its remap changes
--------------------------------------------------
it('released after Control, a key lets go of the one it pressed', function()
  keys('ctrl+h↓ h↑ ctrl+c↓ c↑ ctrl+a↓ a↑ ctrl+shift+n↓ n↑')
  received('delete↓ delete↑ escape↓ escape↑ cmd+left↓ cmd+left↑ shift+down↓ down↑')
end)

it('released with Command, Option or Shift added, a key lets go of the one it pressed', function()
  keys('ctrl+p↓ ctrl+cmd+p↑ ctrl+c↓ ctrl+alt+c↑ ctrl+h↓ ctrl+shift+h↑ ctrl+n↓ ctrl+shift+n↑')
  received('up↓ up↑ escape↓ escape↑ delete↓ delete↑ down↓ shift+down↑')
end)

it('released in an app that keeps its keys, a key lets go of the one it pressed', function()
  keys('ctrl+p↓ ctrl+c↓')
  fake.front = 'net.kovidgoyal.kitty'
  keys('ctrl+p↑ ctrl+c↑')
  received('up↓ escape↓ up↑ escape↑')
end)

it('a key pressed as itself is released as itself', function()
  keys('h↓ ctrl+h↑ ctrl+cmd+p↓ ctrl+p↑ ctrl+shift+c↓ ctrl+c↑')
  fake.front = 'net.kovidgoyal.kitty'
  keys('ctrl+n↓')
  fake.front = 'com.google.Chrome'
  keys('ctrl+n↑')
  received('h↓ ctrl+h↑ ctrl+cmd+p↓ ctrl+p↑ ctrl+shift+c↓ ctrl+c↑ ctrl+n↓ ctrl+n↑')
end)

it('a held key repeats what it pressed, with Shift as it is by then', function()
  keys('ctrl+h↓ h⟳ h↑ h↓ ctrl+h⟳ ctrl+h↑ ctrl+n↓ ctrl+shift+n⟳ ctrl+n↑')
  received('delete↓ delete↓ delete↑ h↓ ctrl+h↓ ctrl+h↑ down↓ shift+down↓ down↑')
end)

it('a key pressed again, its release unseen, lets go of the one it pressed first', function()
  keys('ctrl+h↓ h↓ h↑')
  received('delete↓ delete↑ h↓ h↑')
end)

it('stopping lets go of the keys held', function()
  keys('ctrl+h↓')
  keyboard.stop()
  keys('h↑')
  received('delete↓ delete↑ h↑')
end)

it('an error in the tap lets go of the keys held', function()
  keys('ctrl+h↓')
  hs.application.frontmostApplication = function() error('boom') end
  keys('ctrl+p↓')
  fake.logged = {}
  received('delete↓ ctrl+p↓ delete↑')
end)
