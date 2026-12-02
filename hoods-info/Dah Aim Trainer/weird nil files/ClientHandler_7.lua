game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local Parent = script.Parent
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer.Character then
    LocalPlayer.CharacterAdded:Wait()
end

local v2 = require(script:WaitForChild("OnShoot")).new(Parent)
script.Name = HttpService:GenerateGUID(false)
script.Parent = nil
script = nil
local env = getfenv(1)
env.script = nil
setfenv(1, env)
Parent.Activated:Connect(function() -- line: 24
    -- upvalues:
    --  [1] v2 (copy)

    v2:Activated()
end)
