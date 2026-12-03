--This project is under the GPLv3 license
--https://github.com/morgatronday1234

--WARNING! This was built for AP 0.7, It may need changes for 0.8+!

local geo = peripheral.wrap("back")
local char = string.char(127)
local size = 13

term.setBackgroundColor(colors.black)
term.setTextColor(colors.white)

term.clear()
term.setCursorPos(1, 1)
print("morgatron's shit-ish scanner")
print("(press R to rescan)")
print("Block id: ")
local sblock = read()


local clrs = {colors.magenta, colors.lightBlue, colors.lime, colors.cyan, colors.purple, colors.blue, colors.brown, colors.green, colors.red}

function rescan()
 local scan = geo.scan(size)
 if not (scan) then print("scan not ready") return end
 local tBlocks = setmetatable({}, {["__index"]=table})
 term.clear()

 for _, v in pairs(scan) do
  if (v["y"] == 0) then
   tBlocks:insert(v)
  end
 end

 term.clear()
 for _, block in pairs(tBlocks) do
  if (block["name"] == sblock) then
   term.setTextColor(clrs[math.random(1, #something)])
  else
   term.setTextColor(colors.white)
  end

  local x = (block.x +(math.floor(size /2)+1))
  local z = (block.z +(math.floor(size /2)+1))
  term.setCursorPos(x, z) 
  term.write(char) 
 end
end
rescan()

while(true) do
 local event, key = os.pullEvent("key_up")
 if (keys.getName(key) == "r") then rescan() end
end
