--This project is under the GPLv3 license
--https://github.com/morgatronday1234

--WARNING! This was built for AP 0.7, It may need changes for 0.8+! (Really, Just like remake it from the docs; Its bad)


chat = peripheral.wrap("top")

data = {
 {
  text = "Click Me",
  color = "#00ff99",
  underlined = true,
  clickEvent = {
   action = "run_command",
   value = "/kickme"
  }
 }
}

chat.sendFormattedMessage(textutils.serialiseJSON(data), "owo", "<>")
