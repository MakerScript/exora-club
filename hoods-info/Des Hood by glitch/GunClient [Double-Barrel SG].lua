-- Script Path: game:GetService("Players").bearcomradio2.Backpack["[Double-Barrel SG]"].GunClientShotgun
-- Took 0s to decompile.
-- Executor: Madium (2.0.0)

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Parent = script.Parent
local LocalPlayer = Players.LocalPlayer
local v1 = LocalPlayer.Character

if not v1 then
    v1 = LocalPlayer.CharacterAdded:Wait()
end

local v2 = require(ReplicatedStorage.Modules.Maid).new()
v2:GiveTask(Parent.AncestryChanged:Connect(function() -- line: 14
    -- upvalues:
    --  [1] Parent (copy)
    --  [2] v2 (copy)

    if not Parent.Parent then
        v2:DoCleaning()
    end
end))
v2:GiveTask(LocalPlayer.CharacterAdded:Connect(function(character: Model) -- line: 20
    -- upvalues:
    --  [1] v1 (ref)

    v1 = character
end))
local GunHandler_m = require(ReplicatedStorage.Modules.GunHandler)
local Ammo = Parent:WaitForChild("Ammo", 5)

if not Ammo then
    warn("Ammo not found for", Parent.Name)

    return
end

local Handle = Parent:WaitForChild("Handle")
local cframe = CFrame.new(0, 0.35, -2.2)
local Range = Parent:WaitForChild("Range")
local ShootingCooldown = Parent:WaitForChild("ShootingCooldown")
local Damage = Parent:WaitForChild("Damage")
local v3 = 0
v2:GiveTask(Parent.Activated:Connect(function() -- line: 38
    -- upvalues:
    --  [1] v1 (ref)
    --  [2] Handle (copy)
    --  [3] ShootingCooldown (copy)
    --  [4] v3 (ref)
    --  [5] Ammo (copy)
    --  [6] GunHandler_m (copy)
    --  [7] Parent (copy)
    --  [8] cframe (copy)
    --  [9] Range (copy)
    --  [10] ReplicatedStorage (copy)
    --  [11] Damage (copy)

    if not v1 or not v1.Parent or not Handle.Parent then
        return
    end

    local v4 = os.clock()

    if
        v4 - v3 < ShootingCooldown.Value + 0.0095 + 0.05
        or Ammo.Value < 1
        or _G.GUN_COMBAT_TOGGLE
        or not GunHandler_m.GetCanShoot(v1)
    then
        return
    end

    local v5 = Parent:FindFirstChild("Default")

    if v5 then
        v5 = Parent.Default:FindFirstChild("Mesh")

        if v5 then
            v5 = Parent.Default.Mesh:FindFirstChild("Muzzle")
        end
    end

    local v6 = v5 and v5.WorldPosition or (Handle.CFrame * cframe).Position

    if typeof(v6) ~= "Vector3" then
        return
    end

    v3 = v4
    v5 = {}

    for _ = 1, 5 do
        v4 = math.random() * 0.05
        v4 = if not (math.random() <= 0.5) then v4 else -v4
        local v7 = math.random() * 0.05
        v7 = if not (math.random() <= 0.5) then v7 else -v7
        local v8 = math.random() * 0.05
        v8 = if not (math.random() <= 0.5) then v8 else -v8
        local v10 = v6 + (GunHandler_m.GetAim(v6) + Vector3.new(v4, v7, v8)) * Range.Value
        local t = {
            Shooter = v1,
            Handle = Handle,
            AimPosition = v10,
            BeamColor = Color3.new(1, 0.94902, 0.352941),
            Range = Range.Value
        }
        local v11, v12
        v11, t, v12 = GunHandler_m.Shoot(t)
        table.insert(v5, { AimPosition = v10, Result1 = v11, Result2 = t, Result3 = v12 })
    end

    ReplicatedStorage.GameRemotes.MainGameEvent:FireServer(
        "backdoor",
        Handle,
        v6,
        v5,
        nil,
        nil,
        nil,
        Range.Value,
        Damage.Value
    )
end))
