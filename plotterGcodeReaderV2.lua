--This project is under the GPLv3 license
--https://github.com/morgatronday1234
--Silly project made in about a hour for a discord call in the Minecraft Computer Mods discord, A web plotter.


local args = {...}
assert(type(args[1]) == "string", "Expected filename [gcode file]")
file = args[1]

--local file = "ccinside.gcode"
--local mx, my = 40.0, 40.0 --40mm


local function pos(x, y)
 return line(x, y, x, y);
end

local function doLine(x1, y1, x2, y2)
 conc, err = http.get(("https://teaching-dear-panther.ngrok-free.app/plot?x1=%s&y1=%s&x2=%s&y2=%s"):format(x1, y1, x2, y2))
 conc = true
 if not (conc) then return false, err; end
 --x1, y1, x2, y2

 print(
  ("[DEBUG] Updated to: [%s, %s] %s [%s/%s]"):format(x2, y2, (function(err) if (err) then return "(FAILED)" end return "(PASS)" end)(err), lineCount, _G.maxLine) 
 )
 return true;
end


doLine(0, 0, 0, 0)
print("Centered")

local lx, ly = "0", "0"
_G.lineCount = 0
_G.maxLine = (function() local maxLine = 0 for _ in io.lines(file) do maxLine = maxLine +1 end return maxLine end)()
for line in io.lines(file) do
 lineCount = lineCount +1

 --Fuck it.
 parallel.waitForAny(function()
  pass, lx, ly = xpcall(function(x1, y1, line, lineCount)
   if (line) and (line:find("[XY]")) then 
    local x2, y2 = (line:match("X%d+.%d+"):gsub("X", "")), (line:match("Y%d+.%d+"):gsub("Y", ""))
   
    doLine(x1, y1, x2, y2) --Last post, Next pos.
    return x2, y2
   else
    print(("NIL LINE: %s [%s]"):format(line, lineCount))
   end
  end,
  function(err)
   print(("[ERROR]: %s"):format(err))
  end, 
  lx, ly, line, lineCount)
 end, function()
  local _, key = os.pullEvent("key") --Spam R and hope.
  if (keys.r == key) then
   error("Terminated! ::3")
  end
 end)
end

