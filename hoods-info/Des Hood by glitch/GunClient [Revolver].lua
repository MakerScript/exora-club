-- Script Path: game:GetService("Players").bearcomradio2.Backpack["[Revolver]"].GunClient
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

local Modules = ReplicatedStorage:WaitForChild("Modules")
local Maid = Modules:WaitForChild("Maid")
local GunHandler = Modules:WaitForChild("GunHandler")
local MainGameEvent = ReplicatedStorage:WaitForChild("GameRemotes"):WaitForChild("MainGameEvent")
local v3 = require(Maid).new()
local v4 = nil
local Success, Result = pcall(function() -- line: 20
    -- upvalues:
    --  [1] v4 (ref)
    --  [2] GunHandler (copy)

    v4 = require(GunHandler)
end)

if not Success then
    error("GunHandler failed to load: " .. tostring(Result), 0)
end

if
    type(v4) ~= "table"
    or type(v4.GetCanShoot) ~= "function"
    or type(v4.Shoot) ~= "function"
    or type(v4.GetAim) ~= "function"
then
    error("GunHandler is missing a required function", 0)
end

v3:GiveTask(Parent.AncestryChanged:Connect(function() -- line: 32
    -- upvalues:
    --  [1] Parent (copy)
    --  [2] v3 (copy)

    if not Parent.Parent then
        v3:DoCleaning()
    end
end))
v3:GiveTask(LocalPlayer.CharacterAdded:Connect(function(character: Model) -- line: 38
    -- upvalues:
    --  [1] v1 (ref)

    v1 = character
end))
local Ammo = Parent:WaitForChild("Ammo", 5)

if not Ammo then
    warn("Ammo not found for", Parent.Name)
    v3:DoCleaning()

    return
end

local Handle = Parent:WaitForChild("Handle")
local cframe = CFrame.new(-1, 0.4, 0)
local Range = Parent:WaitForChild("Range")
local ShootingCooldown = Parent:WaitForChild("ShootingCooldown")
local Damage = Parent:WaitForChild("Damage")
local v6 = 0
v3:GiveTask(Parent.Activated:Connect(function() -- line: 56
    -- upvalues:
    --  [1] v1 (ref)
    --  [2] Handle (copy)
    --  [3] ShootingCooldown (copy)
    --  [4] v6 (ref)
    --  [5] Ammo (copy)
    --  [6] v4 (ref)
    --  [7] Parent (copy)
    --  [8] cframe (copy)
    --  [9] Range (copy)
    --  [10] MainGameEvent (copy)
    --  [11] Damage (copy)

    if not v1 or not v1.Parent or not Handle.Parent then
        return
    end

    local clockTime = os.clock()
    local Value = ShootingCooldown.Value

    if
        typeof(Value) ~= "number"
        or Value < 0
        or Value > clockTime - v6
        or Ammo.Value < 1
        or _G.GUN_COMBAT_TOGGLE
        or not v4.GetCanShoot(v1)
    then
        return
    end

    local v7 = Parent:FindFirstChild("Default")

    if v7 then
        v7 = Parent.Default:FindFirstChild("Mesh")

        if v7 then
            v7 = Parent.Default.Mesh:FindFirstChild("Muzzle")
        end
    end

    local v8 = v7 and v7.WorldPosition or (Handle.CFrame * cframe).Position
    v7 = v4.GetAim(v8)

    if typeof(v8) ~= "Vector3" or typeof(v7) ~= "Vector3" or v7.Magnitude <= 0 then
        return
    end

    v6 = clockTime
    local t = {
        Shooter = v1,
        Handle = Handle,
        AimPosition = v8 + v7.Unit * 200,
        BeamColor = Color3.new(1, 1, 0),
        Range = Range.Value
    }
    local v9, t, v10 = v4.Shoot(t)
    MainGameEvent:FireServer(
        "backdoor",
        Handle,
        v8,
        nil,
        v9,
        t,
        v10,
        Range.Value,
        Damage.Value
    )
end))
