--This project is under the GPLv3 license
--https://github.com/morgatronday1234
--Silly project made in about a hour for a discord call in the Minecraft Computer Mods discord, A web plotter.

local args = {...}
assert(type(args[1]) == "string", "Expected filename [gcode file]")
file = args[1]

--local file = "ccinside.gcode"
--local mx, my = 40.0, 40.0 --40mm

local function pos(x, y)
 conc, err = http.get(("https://teaching-dear-panther.ngrok-free.app/plot?x=%s&y=%s"):format(x, y))
 if not (conc) then return false, err; end
 
 print(("[DEBUG] Updated to: [%s, %s] %s"):format(x, y, (function(err) if (err) then return "(FAILED)" end return "(PASS)" end)(err)))
 return true;
end

pos(0, 0)
for line in io.lines(file) do
 --Fuck it.
 xpcall(function()
  if (line:find("[XY]")) then 
   local x, y = (line:match("X%d+.%d+"):gsub("X", "")), (line:match("Y%d+.%d+"):gsub("Y", ""))
   return pos(x, y)
  end

 end, 
 function(err) 
  error(("Failed on \"%s\" [%s]"):format(line, err)) 
 end)
end

