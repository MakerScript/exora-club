local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local v1 = game:GetService("Players")
local Parent = script.Parent
local LocalPlayer = v1.LocalPlayer
v1 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local animationTrack = v1.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Storage.Animations.Aim)
v1 = require(script:WaitForChild("OnShoot")).new(Parent)
script.Name = HttpService:GenerateGUID(false)
script.Parent = nil
script = nil
local env = getfenv(1)
env.script = nil
setfenv(1, env)
Parent.Activated:Connect(function() -- line: 27
    -- upvalues:
    --  [1] v1 (copy)

    v1:Activated()
end)
Parent.Equipped:Connect(function() -- line: 31
    -- upvalues:
    --  [1] animationTrack (copy)

    animationTrack:Play()
end)
Parent.Unequipped:Connect(function() -- line: 35
    -- upvalues:
    --  [1] animationTrack (copy)

    animationTrack:Stop()
end)
