local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Giggand House Party",
   Icon = 0, -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
   LoadingTitle = "Giggand House Party, viel spaß",
   LoadingSubtitle = "by GIGGAND",
   ShowText = "Giggand's Haus Party", -- for mobile users to unhide rayfield, change if you'd like
   Theme = "Default", -- Check https://docs.sirius.menu/rayfield/configuration/themes

   ToggleUIKeybind = "K", -- The keybind to toggle the UI visibility (string like "K" or Enum.KeyCode)

   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false, -- Prevents Rayfield from warning when the script has a version mismatch with the interface

   ConfigurationSaving = {
      Enabled = true,
      FolderName = nil, -- Create a custom folder for your hub/game
      FileName = "Giggand"
   },

   Discord = {
      Enabled = false, -- Prompt the user to join your Discord server if their executor supports it
      Invite = "noinvitelink", -- The Discord invite code, do not include discord.gg/. E.g. discord.gg/ ABCD would be ABCD
      RememberJoins = true -- Set this to false to make them join the discord every time they load it up
   },

   KeySystem = false, -- Set this to true to use our key system
   KeySettings = {
      Title = "Untitled",
      Subtitle = "Key System",
      Note = "No method of obtaining the key is provided", -- Use this to tell the user how to get a key
      FileName = "Key", -- It is recommended to use something unique as other scripts using Rayfield may overwrite your key file
      SaveKey = true, -- The user's key will be saved, but if you change the key, they will be unable to use your script
      GrabKeyFromSite = false, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
      Key = {"Hello"} -- List of keys that will be accepted by the system, can be RAW file links (pastebin, github etc) or simple strings ("hello","key22")
   }
})

--Owner checker
local Players = game:GetService("Players")

local targetUserId = 215362790

Players.PlayerAdded:Connect(function(plr)
    if plr.UserId == targetUserId then
        Rayfield:Notify({
            Title = "Achtung",
            Content = plr.Name .. " [Owner vom Spiel] ist gejoint!",
            Duration = 6,
            Image = 4483362458
        })
    end
end)

local tpTab = Window:CreateTab("Teleport", 4483362458)
local trollTab = Window:CreateTab("Trolling", 4483362458)

local section = tpTab:CreateSection("Teleportiere dich [Im Haus, Eingang usw.]")

tpTab:CreateButton({
    Name = "Tp zum Eingang",
    Interact = "Click",
    Callback = function()
        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-302, 185, 214))
    end,
})

tpTab:CreateButton({
    Name = "Tp zum Flur",
    Interact = "Click",
    Callback = function()
        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-344, 187, 214))
    end,
})

tpTab:CreateButton({
    Name = "Tp zum Gaming Zimmer",
    Interact = "Click",
    Callback = function()
        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-428, 187, 239))
    end,
})

tpTab:CreateButton({
    Name = "Tp zum HotTub",
    Interact = "Click",
    Callback = function()
        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-384, 187, 252))
    end,
})

tpTab:CreateButton({
    Name = "Tp zum Balkon",
    Interact = "Click",
    Callback = function()
        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-472, 187, 209))
    end,
})

tpTab:CreateButton({
    Name = "Tp zum Umzugswagen",
    Interact = "Click",
    Callback = function()
        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-287, 185, 211))
    end,
})


local section = tpTab:CreateSection("Teleportiere dich [Zum Spaßpark, Rutschen etc.]")

tpTab:CreateButton({
    Name = "Tp zum Spaßpark",
    Interact = "Click",
    Callback = function()
        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-351, 186, 367))
    end,
})

tpTab:CreateButton({
    Name = "Tp zum Kebap",
    Interact = "Click",
    Callback = function()
        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-277, 186, 389))
    end,
})

tpTab:CreateButton({
    Name = "Tp zum Kebap",
    Interact = "Click",
    Callback = function()
        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-277, 186, 389))
    end,
})

tpTab:CreateButton({
    Name = "Tp zur gelben Rutsche",
    Interact = "Click",
    Callback = function()
        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-392, 243, 585))
    end,
})

tpTab:CreateButton({
    Name = "Tp zur Großen Rutsche",
    Interact = "Click",
    Callback = function()
        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-384, 231, 579))
    end,
})

tpTab:CreateButton({
    Name = "Tp zur Grünen Rutsche",
    Interact = "Click",
    Callback = function()
        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-352, 231, 582))
    end,
})

tpTab:CreateButton({
    Name = "Tp zur Roten rutsche",
    Interact = "Click",
    Callback = function()
        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-341, 231, 582))
    end,
})


local section = trollTab:CreateSection("Kannst spieler trollen")

trollTab:CreateButton({
    Name = "Aktiviere Fling Gui",
    Interact = "Click",
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AdminEvilDRagon/flng/refs/heads/main/Giggand.lua'))()
    end,
})

trollTab:CreateButton({
    Name = "Infinite Yield",
    Interact = "Click",
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end,
})
