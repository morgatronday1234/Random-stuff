--This project is under the GPLv3 license
--https://github.com/morgatronday1234

--WARNING! This was built for AP 0.7, It may need changes for 0.8+!

local chat = peripheral.wrap("top")
local block = peripheral.wrap("right")
local mon = peripheral.wrap("monitor_0")

mon.setTextScale(0.5)
term.redirect(mon)
term.clear()
term.setCursorPos(1, 1)


local data = block.getBlockData().Items[1]

--print(textutils.serialise(data))
--time for jank fixes

local _, itemModLength = data.id:find(, ":")  
local item = data.id:sub(temModLength+1):gsub("_", " ")

if not (data.tag) then data.tag = {["none"] = nil} end
local message = {
 {["text"] = "["},
 {
  ["text"] = item,
  ["color"] = "#5555FF",
  ["hoverEvent"] = {
   ["action"] = "show_item",
   ["contents"] = {
    ["id"] = data.id,
    ["count"] = 1,
    ["tag"] = textutils.serialiseJSON(data.tag)
   }
  }
 },
 {text = "]"}
}

chat.sendFormattedMessage(textutils.serialiseJSON(message), "§aItem-display", "<>")
