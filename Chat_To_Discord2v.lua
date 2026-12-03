--This project is under the GPLv3 license
--https://github.com/morgatronday1234

--WARNING! This was built for AP 0.7, It may need changes for 0.8+!
--Don't use this; Ever, Just use 

local chat = peripheral.wrap("right")
local pl = peripheral.wrap("left")

local header = {
 ["Content-Type"] = "application/json"
}

local url = ""--Discord webhook goes here

local function chat()
 while(true) do
  local event, username, message = os.pullEvent("chat") 
  local player = pl.getPlayerPos(username)
  --Yes this is mesy, No im not sorry. I tryd it the easy way, I regret that.  
  --print(textutils.serialise(player))
  local sgchar = string.char(167)
  local formated_pos = "|"..sgchar.."X:"..player.x..""..sgchar.."Y:"..player.y..""..sgchar.."Z:"..player.z..""..sgchar.."Dim:"..player.dimension..""..sgchar.."Health:"..player.health.."/"..player.maxHealth
  
  -- buggey ahha code, Need to fix
  -- future me, You don't ever fix this
  -- Even more future me, You still don't ever fix this; Lazy fuck.
  local body_chat = {
   ["content"] = message,
   ["username"] = username..formated_pos,
    --Mmmmmmmm, Yes username=username Thats sensable, "Why not change the var name" You ask? Well This works, Thats it.
   ["allowed_mentions"] = { -- disallow pings, Doesn't stop embeds.
    ["parse"] = {}
   },
   ["avatar_url"] = "https://minotar.net/helm/"..username.."/100.png"
  }
  http.post(url,textutils.serialiseJSON(body_chat), header)--If it fails, It fails.
 end
end
function join()
 while(true) do
  local event, username, dim = os.pullEvent("playerJoin")
 
  local body_playerJoin = {
     ["content"] = username.." Has joined the server in: "..dim,
     ["username"] = "System",
     ["avatar_url"] = "https://www.ikea.com/gb/en/images/products/blahaj-soft-toy-shark__0710175_pe727378_s5.jpg"
  }
 
  http.post(url, textutils.serialiseJSON(body_playerJoin), header)
 end
end
function leave()
 while(true) do
  local event, username, dim = os.pullEvent("playerLeave")
     
  local body_playerLeave = {
     ["content"] = username.." Has Left the server in: "..dim,
     ["username"] = "System",
     ["avatar_url"] = "https://www.ikea.com/gb/en/images/products/blahaj-soft-toy-shark__0710175_pe727378_s5.jpg"
  }
        
  http.post(url, textutils.serialiseJSON(body_playerLeave), header)
 end
end

parallel.waitForAll(chat, join, leave)
