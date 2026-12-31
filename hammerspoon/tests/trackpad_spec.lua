-- trackpad.lua: clicks with three and four fingers
local fake = require('hs')
local t = require('t')
local it, keys, expect, received = t.it, t.keys, t.expect, t.received

it('a click with three fingers is Fn, down while the click is', function()
  keys('3fingers click↓')
  received('fn↓')
  keys('click⇢ click↑ 0fingers')
  received('fn↓ fn↑')
end)

it('a click with four fingers is Return', function()
  keys('4fingers click↓ click↑')
  received('return↓ return↑')
end)

it('a secondary click with three or four fingers is the same', function()
  keys('3fingers rightclick↓ rightclick⇢ rightclick↑ 4fingers rightclick↓ rightclick↑')
  received('fn↓ fn↑ return↓ return↑')
end)

it('clicks with other numbers of fingers, or none, reach the apps', function()
  keys('click↓ click⇢ click↑ 1fingers click↓ click↑ 2fingers rightclick↓ rightclick↑ 5fingers click↓ click↑')
  received('click↓ click⇢ click↑ click↓ click↑ rightclick↓ rightclick↑ click↓ click↑')
end)

it('fingers lifted before the click ends leave it the same key', function()
  keys('3fingers click↓ 1fingers click⇢ click↑ click↓ click↑')
  received('fn↓ fn↑ click↓ click↑')
end)

it('gestures without touches leave the fingers as they were', function()
  keys('3fingers pinch click↓ pinch click↑')
  received('fn↓ fn↑')
end)

it('a click whose release went unseen lets its key go at the next', function()
  keys('3fingers click↓ 1fingers click↓ click↑')
  received('fn↓ click↓ fn↑ click↑')
end)

it("Fn reaches an event tap ahead of the config's, as Typeless's may be", function()
  local seen = {}
  local types = hs.eventtap.event.types
  local tap = hs.eventtap.new({ types.flagsChanged }, function(event) table.insert(seen, fake.describe(event)) end)
  table.insert(fake.taps, 1, tap)
  keys('3fingers click↓ click↑')
  expect(table.concat(seen, ' '), 'fn↓ fn↑')
end)

it('stopping lets the key go', function()
  keys('3fingers click↓')
  keyboard.stop()
  received('fn↓ fn↑')
end)
