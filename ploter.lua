--This project is under the GPLv3 license
--https://github.com/morgatronday1234
--Silly project made in about a hour for a discord call in the Minecraft Computer Mods discord, A web plotter.


local incSize = 1 --DON'T TOUCH!
local mx, my = 40*incSize, 40*incSize --I HOPE THIS IS RIGHT!
local xrel, yrel = 0, 0

--it works somehow- Just don't touch inc size.

print(("Bounds: [%s, %s]"):format(mx, my))

local function pos(x, y)
 conc, err = http.get(("https://teaching-dear-panther.ngrok-free.app/plot?x=%s&y=%s"):format(x, y))
 if not (conc) then return false, err; end
 
 xrel, yrel = x, y
 
 print(("[DEBUG] Updated to: [%s, %s]"):format(xrel, yrel))
 return true;
end

local function center()
 xrel, yrel = mx/2, my/2
 return pos(mx/2, my/2)
end

-- +x right, -x left, -y down, +y up
--I hope thats right? Eh.

local function left(i)
 local amount = (i) or incSize

 if (xrel+amount > mx) then
  return false;
 end
 xrel = xrel +amount
 
 return pos(xrel, yrel);
end

local function right(i)
 local amount = (i) or incSize

 if (xrel-amount < 0) then
  return false;
 end
 xrel = xrel -amount
   
 return pos(xrel, yrel);
end

local function up(i)
 local amount = (i) or incSize
 
 if (yrel+amount > my) then
  return false;
 end
 yrel = yrel +amount
 
 return pos(xrel, yrel);
end
 
local function down(i)
 local amount = (i) or incSize

 if (yrel-amount < 0) then
  return false;
 end
 yrel = yrel-amount
 
 return pos(xrel, yrel);
end

pos(1, 1)
--up(20)
os.sleep(0.5)


--[[
local state = true
local width = 4*incSize
local amp = 6*incSize
for i=1, (mx/width) do

 left(width)
 if (state) then
  up(amp)
 else
  down(amp)
 end
 
 state = not state
end
]]


