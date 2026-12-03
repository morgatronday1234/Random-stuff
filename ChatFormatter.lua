--This project is under the GPLv3 license
--https://github.com/morgatronday1234

--WARNING! This was built for AP 0.7, It may need changes for 0.8+!

local chat = peripheral.wrap("left")

local nicknames = {
}

local function getNickname(name)
 if not (name) then return false end

 if (nicknames[name]) then
  return nickanmes[name]
 else 
  return name
 end
end

local function ChatModifier() while(true) do
 local event, user, message, _, invisible = os.pullEvent("chat")

 if (invisible) and (message:find("c ") == 1) then
  print("color", message:find(, "c "))
  message = message:gsub("c ", "")

  messageOut = message:gsub("&([0-9a-fkimnor])", utf8.char(167).."%1") 
  chat.sendMessage(messageOut, getNickname(user), "<>")
 elseif (invisible) and (message:find("f ") == 1) then
  print("Format", message:find("f "))
  message = message:gsub("f ", "")
  messageOut = message
  
  local pass, err = pcall(chat.sendFormattedMessage, messageOut, getNickname(user), "<>")
  local errorMessageJson;
  if not (pass) then
   errorMessageJson = textutils.serialiseJSON({
    {
     ["text"] = "Error: ", 
     ["color"] = "#FF5555", 
     ["italic"] = true
    },
    {
     ["text"] = tostring(err), 
     ["color"] = "#555555",
     ["italic"] = true,
     ["HoverEvent"] = {
      ["action"] = "show_text",
      ["contents"] = {
       {["text"] = "Click to copy text"}
      }
     },
     ["clickEvent"] = {
      ["action"] = "copy_to_clipboard",
      ["value"] = tostring(err)  
     }
    }
   })
   chat.sendFormattedMessageToPlayer(errorMessageJson, user, "Chat Modifier", "<>")
  end
 end
end end

parallel.waitForAny(ChatModifier)

