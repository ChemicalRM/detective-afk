-- Load Rayfield Library
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Create Window
local Window = Rayfield:CreateWindow({
   Name = "Detective Hub - Auto Teleport",
   LoadingTitle = "Loading Teleport Module...",
   LoadingSubtitle = "by You",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "DetectiveHub",
      FileName = "AutoTeleport"
   },
   KeySystem = false,
})

-- Create Tab and Section
local Tab = Window:CreateTab("Main", "rewind")
local Section = Tab:CreateSection("Teleportation")

-- Variables
local autoTeleportEnabled = true -- Set to true so it's on by default
local targetPosition = CFrame.new(21160.70, 63.23, -773.48)

-- Teleport Loop
task.spawn(function()
   while true do
      if autoTeleportEnabled then
         local player = game.Players.LocalPlayer
         local character = player.Character
         if character and character:FindFirstChild("HumanoidRootPart") then
            character.HumanoidRootPart.CFrame = targetPosition
         end
      end
      task.wait(0.5) -- Adjust delay between teleports if needed
   end
end)

-- Create Rayfield Toggle (On by Default)
local Toggle = Tab:CreateToggle({
   Name = "Auto Teleport Loop",
   CurrentValue = true, -- Matches the default state
   Flag = "AutoTeleportToggle",
   Callback = function(Value)
      autoTeleportEnabled = Value
   end,
})

Rayfield:LoadConfiguration()
