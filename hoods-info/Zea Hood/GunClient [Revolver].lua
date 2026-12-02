-- Script Path: game:GetService("Players").bearcomradio2.Backpack["[Revolver]"].GunClient
-- Took 0s to decompile.
-- Executor: Madium (2.0.0)

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local v1 = game:GetService("Players")
local Parent = script.Parent
local LocalPlayer = v1.LocalPlayer
v1 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local v2 = require(ReplicatedStorage.Modules.Maid).new()
v2:GiveTask(Parent.AncestryChanged:Connect(function() -- line: 14
    -- upvalues:
    --  [1] Parent (copy)
    --  [2] v2 (copy)

    if not Parent.Parent then
        v2:DoCleaning()
    end
end))
local v3 = 0
local GunHandler_m = require(ReplicatedStorage.Modules.GunHandler)
local Ammo = Parent:WaitForChild("Ammo", 5)

if not Ammo then
    warn("Ammo not found for", Parent.Name)

    return
end

local Handle = Parent:WaitForChild("Handle")
local cframe = CFrame.new(-1, 0.4, 0)
local Range = Parent:WaitForChild("Range")
local Value = Parent:WaitForChild("ShootingCooldown").Value
local Value_1 = Parent:WaitForChild("Damage").Value
v2:GiveTask(Parent.Activated:Connect(function() -- line: 33
    -- upvalues:
    --  [1] v3 (ref)
    --  [2] Value (copy)
    --  [3] Ammo (copy)
    --  [4] GunHandler_m (copy)
    --  [5] v1 (copy)
    --  [6] Handle (copy)
    --  [7] cframe (copy)
    --  [8] Parent (copy)
    --  [9] Range (copy)
    --  [10] ReplicatedStorage (copy)
    --  [11] Value_1 (copy)

    if
        tick() - v3 < Value
        or Ammo.Value < 1
        or _G.GUN_COMBAT_TOGGLE
        or not GunHandler_m.GetCanShoot(v1)
    then
        return
    end

    v3 = tick()
    local Position = (Handle.CFrame * cframe).Position
    local v4 = if Parent:FindFirstChild("Default") then if Parent.Default:FindFirstChild("Mesh") then Parent.Default.Mesh:FindFirstChild(
        "Muzzle"
    ) or { WorldPosition = Position } else { WorldPosition = Position } else {
        WorldPosition = Position
    }
    local t = {
        Shooter = v1,
        Handle = Handle,
        ForcedOrigin = v4.WorldPosition,
        AimPosition = nil,
        BeamColor = nil,
        Range = nil
    }
    local Shoot = GunHandler_m.Shoot
    t.AimPosition = v4.WorldPosition + GunHandler_m.GetAim(v4.WorldPosition) * 200
    t.BeamColor = Color3.new(1, 0.94902, 0.352941)
    t.Range = Range.Value
    local v5, t, v6 = Shoot(t)
    ReplicatedStorage.GameRemotes.MainGameEvent:FireServer(
        "ShootGun",
        Handle,
        v4.WorldPosition,
        nil,
        v5,
        t,
        v6,
        Range.Value,
        Value_1
    )
end))
