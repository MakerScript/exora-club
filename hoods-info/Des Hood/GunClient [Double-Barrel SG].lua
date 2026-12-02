-- Script Path: game:GetService("Players").bearcomradio2.Backpack["[Double-Barrel SG]"].GunClientShotgun
-- Took 0s to decompile.
-- Executor: Madium (2.0.0)

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Parent = script.Parent
local v1 = require(ReplicatedStorage.Replicated.Game.Modules.Maid).new()
v1:GiveTask(Parent.AncestryChanged:Connect(function() -- line: 11
    -- upvalues:
    --  [1] Parent (copy)
    --  [2] v1 (copy)

    if not Parent.Parent then
        v1:DoCleaning()
    end
end))
local t = {
    Remote = ReplicatedStorage.Replicated.x43ebba2c37e.dfaea22aab7e.q67a7fe528e4,
    Pellets = 5,
    Spread = "Double",
    Offset = CFrame.new(0, 0.35, -2.2),
    CooldownPad = 0.0595
}
require(ReplicatedStorage.Replicated.Game.Modules.SmoothShoot).Bind(Parent, v1, t)
