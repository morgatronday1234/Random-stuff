--This project is under the GPLv3 license
--https://github.com/morgatronday1234

local APIKey = "" --Add unrealspeech key here
local aukit = require("aukit")

while(true) do
 local responseFromTts = textutils.unserialiseJSON(
  http.post("https://api.v8.unrealspeech.com/speech", textutils.serialiseJSON({
   --Body
   ["Text"] = tostring(read()), 
   ["VoiceId"] = "Noah"
  }), {
   --Headers
   ["Content-Type"] = "application/json", 
   ["Authorization"] = "Bearer "..APIKey
  }).readAll()
 )
 local ttsDataMp3 = http.get({
  ["url"] = responseFromTts.OutputUri, 
  ["binary"] = true
 }).readAll()

 local dfpwmUri = http.post("https://remote.craftos-pc.cc/music/upload", ttsDataMp3).readAll()
 shell.execute("austream", ("https://remote.craftos-pc.cc/music/content/%s.wav"):format(dfpwmUri))
end
--fs.delete(response_from_tts.TaskId..".dfpwm")
