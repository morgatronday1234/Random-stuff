--This project is under the GPLv3 license
--https://github.com/morgatronday1234

local args = {...}
assert((type(args[1]) == "string"), "Expected filename [gcode file]")
local file = args[1] 

--local file = "ccinside.gcode"

local expect = require("cc.expect")
local maxBedX, maxBedY = 40.0, 40.0 --40mm
local baseUrl = "https://pigusplotter.shares.zrok.io"
local penDownValue = "-0.10"
_G.dryMode = false --Heh, This is dumb.




local function doLine(x1, y1, x2, y2)
 expect(1, x1, "number", "string") expect(2, y1, "number", "string")
 expect(3, x2, "number", "string") expect(4, y2, "number", "string") 
 

 local conc, err;
 if (_G.dryMode) then 
  if not (_G.dryWarningSent) then _G.dryWarningSent = true; print("Warning! Running in debug mode.") end

  conc, err = {["readAll"]=function() return ""; end}, nil
  goto skipHTTP;
 end

 --x1, y1, x2, y2
 conc, err = http.post((baseUrl.."/plot?x1=%s&y1=%s&x2=%s&y2=%s"):format(x1, y1, x2, y2), "")
 ::skipHTTP::
 
 if not (conc) then return false, err; end

 print(
  ("[DEBUG] Updated to: [%s, %s -> %s, %s] (%s) [%s/%s]"):format(
   x1, y1, x2, y2, 
   (function(err)
    if (err) then return "FAILED"; else return "PASS"; end
   end)(err),
   pointCount, pointMax
  ) 
 )


 return true;
end


local function pos(x, y)
 return doLine(x, y, x, y);
end


local function getPos()
 local conc, err = http.get((baseUrl.."/getpos"))
 if not (conc) then return false, err; end
 local data = conc.readAll()
 if not (data) then return false, data, err; end

 local xStr, yStr = data:match("[%d-]+%.[%d-]+"), data:gsub("[%d-]+%.[%d-]+ ", ""):match("[%d-]+.[%d-]+")
 
 return xStr, yStr;
end


local function getFileData(file)
 expect(1, file, "string")
 if not (fs.exists(file)) then return false, "Not a file"; end

 local file = fs.open(file, "r")
 if not (file) then return false, "Failed to open file"; end

 
 return file.readAll(), nil
end


--Tests calls, Arg two Is for general tests. Leave blank in most cases.
if ( (args[2] == "API") or (tostring(args[2]):upper() == "API") ) then 
 local pass, err = getPos() --X, Y; Or false, Err
 if (pass) then pass = "TRUE" err = "" else pass = "FALSE" end

 print(("Can reach API?: %s [%s]"):format(pass, err)) 
 error("API TEST EXIT") 
elseif ( (args[2] == "DRY") or (tostring(args[2]):upper() == "DRY") ) then
 print("Warning, Dry run enabled; API will not be called.")
 _G.dryMode = true
end
--


--Setup
local lx, ly = "0", "0"

_G.pointCount = 0
_G.pointMax = 0
_G.instructionCount = 0 --Not used, There isn't a reliable way to increment this live, Since we convert to a trimmed array of commands.
_G.instructionMax = 0
_G.instructions = setmetatable({}, {["__index"]=table, ["__call"]=function(t) return pairs(t); end})

--File praser.
for line in io.lines(file) do 
 if (line:find("G0*[0123]")) then
  local x = ((line:match("X[%d-]+.[%d-]+") or "-"):gsub("X", ""))
  local y = ((line:match("Y[%d-]+.[%d-]+") or "-"):gsub("Y", ""))
  local z = ((line:match("Z[%d-]+.[%d-]+") or "-"):gsub("Z", ""))

  instructions:insert({
   ["x"] = (function(x) if (x ~= "-") then return x; else return nil; end end)(x),
   ["y"] = (function(y) if (y ~= "-") then return y; else return nil; end end)(y),
   ["down"] = (function(z) if (z == penDownValue) then return true; else return false; end end)(z)
  })

  pointMax = pointMax +1
 end
 
 _G.instructionMax = instructionMax +1
end


print(
 ("Insturctions: [%s]\nPoints: [%s/%s] (Cln:%s)\n"):format(
  instructionMax,
  pointCount,
  pointMax,
  #instructions
 )
)
os.sleep(3)
if (#instructions ~= pointMax) then print(("WARNING! instructions (%s) & pointMax (%s) DO NOT MATCH, This will cause issues!"):format(#instructions, pointMax) ) os.sleep(1) end


--Home
pos(0, 0)
print("Centered\n")

for index, line in instructions() do
 local x1, y1 = line.x, line.y
 local x2, y2 = lx, ly
 
 
 if (line.down == false) then x2, y2 = x1, y1 end --If the pen is not down then skip to the next point and start there.
 --print(("X:%s, Y:%s, Down?: %s"):format(line.x, line.y, line.down))
 if (x1 == nil or y1 == nil) then goto continue; end
 doLine(x1, y1, x2, y2) --Last post, Next pos.
 
 _G.pointCount = index --Im so fucking tired of this shit.
 lx, ly = x1, y1;
 ::continue::
end

print(
 ("Insturctions: [%s]\nPoints: [%s/%s] (Cln:%s)\n"):format(
  instructionMax,
  pointCount,
  pointMax,
  #instructions
 )
)