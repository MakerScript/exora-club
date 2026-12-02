-- Script Path: game:GetService("Players").bearcomradio2.Backpack["[Double-Barrel SG]"].LocalScript
-- Took 0.01s to decompile.
-- Executor: Madium (2.0.0)

local cframe = CFrame.new(0, 0.35, -2.2)
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent
local Handle = Parent:WaitForChild("Handle")
local v1 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local GunModule_m = require(ReplicatedStorage.Modules.GunModule)
local Config_m = require(ReplicatedStorage.Modules.GunModule.Config)
local Inventory_m = require(ReplicatedStorage.Inventory)
Handle:WaitForChild("ShootSound")
local Value = Parent.Ammo.Value
local Value_1 = Parent:WaitForChild("Range").Value
local v2 = 0
local Value_2 = Parent:WaitForChild("ShootingCooldown").Value
require(game.ReplicatedStorage.Modules.OOP).new()
LocalPlayer:GetMouse()
local Shooting = Parent:WaitForChild("Shooting")
local _ = workspace.CurrentCamera
v1:WaitForChild("Humanoid", math.huge)
v1:WaitForChild("FULLY_LOADED_CHAR", math.huge)
ReplicatedStorage:WaitForChild("MainEvent", math.huge)
local GunRemote = ReplicatedStorage:WaitForChild("GunRemote")
LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainScreenGui", 5)

function calculateDamage(arg1, arg2) -- line: 28
    if
        arg1.Name == "Head"
        or arg1:FindFirstChild("HairAttachment")
        or arg1:FindFirstChild("HatAttachment")
    then
        return arg2 * 2
    end

    if arg1.Name == "UpperTorso" or arg1.Name == "LowerTorso" or arg1.Name == "HumanoidRootPart" then
        return arg2 * 1.5
    end

    return arg2
end

function armorDamage(arg3, arg4) -- line: 38
    -- upvalues:
    --  [1] Players (copy)
    --  [2] TweenService (copy)

    local playerFromCharacter = Players:GetPlayerFromCharacter(arg3.Parent)
    local BodyEffects = playerFromCharacter.Character:WaitForChild("BodyEffects")

    if BodyEffects and BodyEffects:FindFirstChild("Armor") then
        if BodyEffects:FindFirstChild("Armor") then
            arg3.Health = math.clamp(arg3.Health - arg4 / 10, 0.5, arg3.MaxHealth)
        end

        local Vest = playerFromCharacter.Character.HumanoidRootPart:FindFirstChild("DefenseBBGUI").Vest

        if Vest then
            Vest.ImageTransparency = 0
            TweenService:Create(Vest, TweenInfo.new(0.5), { ImageTransparency = 1 }):Play()
        end
    end
end

local function ClientDamage(arg5) -- line: 54
    -- upvalues:
    --  [1] Players (copy)
    --  [2] v1 (copy)
    --  [3] Config_m (copy)
    --  [4] Parent (copy)

    if not arg5 then
        return
    end

    local Model = arg5:FindFirstAncestorOfClass("Model")
    local v5 = Model

    if v5 then
        v5 = Model:FindFirstChildOfClass("Humanoid")
    end

    local v6 = Model

    if v6 then
        v6 = Players:GetPlayerFromCharacter(Model)
    end

    local v7 = Model

    if v7 then
        v7 = Model:FindFirstChild("BodyEffects")
    end

    if not v5 or not v6 or Model == v1 or not v7 then
        return
    end

    v6 = v7:FindFirstChild("K.O")

    if
        not v6
        or v6.Value
        or not Model:FindFirstChild("FULLY_LOADED_CHAR")
        or Model:FindFirstChild("BULLET_DEFVALUE")
        or Model:FindFirstChildWhichIsA("ForceField")
    then
        return
    end

    local v8 = calculateDamage(arg5, Config_m[Parent.Name].Damage)
    local Armor = v7:FindFirstChild("Armor")

    if Armor and Armor.Value > 0 then
        armorDamage(v5, v8)

        return
    end

    v5.Health = math.clamp(v5.Health - v8, 0.5, v5.MaxHealth)
end

local function isCharacterPart(arg6) -- line: 75
    -- upvalues:
    --  [1] v1 (copy)
    --  [2] LocalPlayer (copy)

    if typeof(arg6) ~= "Instance" or not arg6:IsA("BasePart") then
        return false
    end

    local Model_1 = arg6:FindFirstAncestorOfClass("Model")

    while Model_1 do
        if Model_1:FindFirstChildOfClass("Humanoid") then
            return if Model_1 == v1 then false else Model_1 ~= LocalPlayer.Character
        end

        Model_1 = Model_1:FindFirstAncestorOfClass("Model")
    end

    return false
end

local v11 = 0

local function showHitMarker(arg7, arg8) -- line: 88
    -- upvalues:
    --  [1] isCharacterPart (copy)
    --  [2] LocalPlayer (copy)
    --  [3] v11 (ref)

    if _G.HitMarkers ~= true then
        return
    end

    local v12 = false
    local v13 = arg8

    for index = 1, v13 do
        if isCharacterPart(arg7[index]) then
            v12 = true
            break
        end
    end

    if not v12 then
        return
    end

    v12 = LocalPlayer:FindFirstChild("PlayerGui")
    local v14 = v12

    if v14 then
        v14 = v12:FindFirstChild("MainScreenGui")
    end

    local v15 = v14

    if v15 then
        v15 = v14:FindFirstChild("Aim")
    end

    v14 = v15

    if v14 then
        v14 = v15:FindFirstChild("HitMarker")
    end

    if not v14 then
        return
    end

    v11 += 1
    local v16 = v11
    v14.Visible = true
    local Sound = Instance.new("Sound")
    Sound.SoundId = "rbxassetid://102430607507222"
    Sound.Volume = 0.6
    Sound.Parent = v12:FindFirstChild("Framework") or v12
    Sound:Play()
    game:GetService("Debris"):AddItem(Sound, 0.6)
    task.delay(0.1, function() -- line: 118
        -- upvalues:
        --  [1] v11 (ref)
        --  [2] v16 (copy)
        --  [3] v14 (copy)

        if v11 == v16 then
            v14.Visible = false
        end
    end)
end

Parent.Activated:Connect(function() -- line: 125
    -- upvalues:
    --  [1] Shooting (copy)
    --  [2] v2 (ref)
    --  [3] Value_2 (copy)
    --  [4] Parent (copy)
    --  [5] GunModule_m (copy)
    --  [6] v1 (copy)
    --  [7] Handle (copy)
    --  [8] cframe (copy)
    --  [9] Config_m (copy)
    --  [10] LocalPlayer (copy)
    --  [11] Inventory_m (copy)
    --  [12] Value_1 (copy)
    --  [13] Value (copy)
    --  [14] GunRemote (copy)
    --  [15] showHitMarker (copy)
    --  [16] ClientDamage (copy)

    if
        not Shooting.Value
        and tick() - v2 >= Value_2 + 0.1
        and Parent.Ammo.Value >= 1
        and not _G.GUN_COMBAT_TOGGLE
        and GunModule_m.getCanShoot(v1)
    then
        v2 = tick()
        local v17 = if Parent:FindFirstChild("Default") then if Parent.Default:FindFirstChild(
            "Mesh"
        ) then if Parent.Default.Mesh:FindFirstChild("Default") then Parent.Default.Mesh.Default:FindFirstChild(
            "Muzzle"
        ) or { WorldPosition = (Handle.CFrame * cframe).Position } else {
            WorldPosition = (Handle.CFrame * cframe).Position
        } else { WorldPosition = (Handle.CFrame * cframe).Position } else {
            WorldPosition = (Handle.CFrame * cframe).Position
        }
        local v18 = Config_m[Parent.Name]
        local v19 = Config_m[Parent.Name].RandomBulletOffsets[math.random(
            1,
            #v18.RandomBulletOffsets
        )]
        local t = {}
        local t_1 = {}
        local t_2 = {}
        local t_3 = {}
        local t_4 = {}
        v18 = nil
        local decodedValue = game:GetService("HttpService"):JSONDecode(
            LocalPlayer:WaitForChild("DataFolder").Information.EquippedData.Value
        )

        if decodedValue["Bullet Effects"] then
            v18 = Inventory_m["Bullet Effects"][decodedValue["Bullet Effects"]]
        end

        local v20 = LocalPlayer.DataFolder.Information.GunDelay.Value

        if
            LocalPlayer:FindFirstChild("DataFolder")
            and LocalPlayer.DataFolder:FindFirstChild("Information")
        then
            v20 = LocalPlayer.DataFolder.Information.GunDelay.Value or 0
        end

        local v21 = math.clamp(v20, 0, 200) / 1000
        local WorldPosition = v17.WorldPosition
        local v23, v24 = GunModule_m.getAim(WorldPosition, Value_1)
        local v26 = WorldPosition + v23 * math.min(v24, Value_1)
        task.delay(v21, function() -- line: 155
            -- upvalues:
            --  [1] Value (ref)
            --  [2] t_4 (copy)
            --  [3] WorldPosition (copy)
            --  [4] v26 (copy)
            --  [5] v19 (copy)
            --  [6] t (copy)
            --  [7] t_1 (copy)
            --  [8] t_2 (copy)
            --  [9] t_3 (copy)
            --  [10] GunModule_m (ref)
            --  [11] v1 (ref)
            --  [12] Handle (ref)
            --  [13] Value_1 (ref)
            --  [14] v18 (ref)
            --  [15] GunRemote (ref)
            --  [16] Parent (ref)
            --  [17] showHitMarker (ref)
            --  [18] ClientDamage (ref)
            --  [19] LocalPlayer (ref)
            --  [20] Config_m (ref)

            if Value < 1 then
                return
            end

            for index_1 = 1, 5 do
                t_4[index_1] = WorldPosition + (v26 - WorldPosition).Unit * 5 - v19[index_1]
                t[index_1], t_1[index_1], t_2[index_1], t_3[index_1] = GunModule_m.shoot(
                    {
                        Shooter = v1,
                        Handle = Handle,
                        AimPosition = t_4[index_1],
                        BeamColor = nil,
                        ForcedOrigin = WorldPosition,
                        Range = Value_1,
                        BulletType = _G.BulletType,
                        BulletEffect = v18
                    }
                )
            end

            local t_6 = {}

            for index_2 = 1, 5 do
                if t[index_2] then
                    local t_7 = { Part = t_1[index_2], Pos = t[index_2] }
                    t_6[#t_6 + 1] = t_7
                end
            end

            GunRemote:FireServer(
                workspace:GetServerTimeNow(),
                WorldPosition,
                v26,
                t_6,
                Parent
            )
            showHitMarker(t_1, 5)
            pcall(ClientDamage, t_1[1])
            local ReduceWalk_IntValue = Instance.new(
                "IntValue",
                LocalPlayer.Character.BodyEffects:FindFirstChild("Movement")
            )
            ReduceWalk_IntValue.Name = "ReduceWalk"
            game:GetService("Debris"):AddItem(ReduceWalk_IntValue, Config_m[Parent.Name].Debounce)
        end)
    end
end)
