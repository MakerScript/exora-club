-- Script Path: game:GetService("ReplicatedStorage").Replicated.Game.Modules.SmoothShoot
-- Took 0.02s to decompile.
-- Executor: Madium (2.0.0)

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local Modules = ReplicatedStorage.Replicated.Game.Modules
local GunHandler_m = require(Modules.GunHandler)
local SkinModules_m = require(Modules.SkinModules)
local Offsets_m = require(Modules.Offsets)
local t = {}
local t_1 = {
    Tactical = Offsets_m,
    Double = {
        {
            Vector3.new(0, 0, 0),
            Vector3.new(-0.18, -0.18, 0),
            Vector3.new(0.38, 0.38, 0),
            Vector3.new(0.3, 0.3, 0),
            Vector3.new(-0.1, -0.1, 0)
        },
        {
            Vector3.new(0, 0, 0),
            Vector3.new(0.46, 0.46, 0),
            Vector3.new(0.38, 0.38, 0),
            Vector3.new(0.3, 0.3, 0),
            Vector3.new(-0.1, 0, -0.1)
        },
        {
            Vector3.new(0, 0, 0),
            Vector3.new(0.18, 0, 0.18),
            Vector3.new(-0.38, 0, -0.38),
            Vector3.new(-0.3, 0, -0.3),
            Vector3.new(0.1, 0, 0.1)
        },
        {
            Vector3.new(0, 0, 0),
            Vector3.new(-0.46, 0, -0.46),
            Vector3.new(-0.38, 0, -0.38),
            Vector3.new(-0.3, 0, -0.3),
            Vector3.new(0.1, 0, 0.1)
        },
        {
            Vector3.new(0, 0, 0),
            Vector3.new(-0.46, 0, 0.42),
            Vector3.new(-0.38, 0, 0.35),
            Vector3.new(-0.3, 0, 0.28),
            Vector3.new(0.1, 0, -0.1)
        },
        {
            Vector3.new(0, 0, 0),
            Vector3.new(0.2, -0.2, 0),
            Vector3.new(-0.38, 0.35, 0),
            Vector3.new(-0.3, 0.28, 0),
            Vector3.new(0.1, -0.1, 0)
        },
        {
            Vector3.new(0, 0, 0),
            Vector3.new(-0.2, -0.2, 0),
            Vector3.new(0.38, 0.35, 0),
            Vector3.new(0.3, 0.28, 0),
            Vector3.new(-0.1, -0.1, 0)
        },
        {
            Vector3.new(0, 0, 0),
            Vector3.new(0.46, 0.42, 0),
            Vector3.new(0.38, 0.35, 0),
            Vector3.new(0.3, 0.28, 0),
            Vector3.new(-0.1, -0.1, 0)
        }
    }
}
t.Offsets = t_1

local _ = function(arg1) --[[ bulletColor ]] -- line: 34
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] HttpService (copy)
    --  [3] SkinModules_m (copy)

    local Success, Result = pcall(function() -- line: 35
        -- upvalues:
        --  [1] LocalPlayer (ref)
        --  [2] HttpService (ref)
        --  [3] arg1 (copy)
        --  [4] SkinModules_m (ref)

        local DataFolder = LocalPlayer:FindFirstChild("DataFolder")
        local v1 = DataFolder

        if v1 then
            v1 = DataFolder.Information:FindFirstChild("EquipSkins")
        end

        if not v1 then
            return nil
        end

        local decodedValue = HttpService:JSONDecode(v1.Value)
        v1 = decodedValue["[Bullet Colors]@" .. arg1.Name]
        local v2 = v1 ~= nil and v1 or decodedValue["[Bullet Colors]"]

        if v2 and v2 ~= false and SkinModules_m["[Bullet Colors]"] then
            local v3 = SkinModules_m["[Bullet Colors]"][v2]

            if v3 and v3.BorderColor then
                return typeof(v3.BorderColor[2]) == "ColorSequence" and v3.BorderColor[2] or v3.BorderColor[1]
            end
        end

        return nil
    end)

    return Success and Result or Color3.new(1, 0.94902, 0.352941)
end

local function kick() -- line: 54
    -- upvalues:
    --  [1] LocalPlayer (copy)

    if _G.ToggleRecoil or LocalPlayer:GetAttribute("AimSystem") == "Zee" then
        return
    end

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local v6 = CurrentCamera.CFrame
    local Angles = CFrame.Angles
    local v7 = if not (math.random() > 0.5) then -0.004363323129985824 else 0.004363323129985824
    CurrentCamera.CFrame = v6 * Angles(0.004363323129985824, v7 * 0.5, 0)
end

function t.Bind(arg2, arg3, arg4) -- line: 62
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] GunHandler_m (copy)
    --  [3] kick (copy)
    --  [4] HttpService (copy)
    --  [5] SkinModules_m (copy)
    --  [6] t (copy)
    --  [7] Offsets_m (copy)

    local Ammo = arg2:WaitForChild("Ammo", 5)

    if not Ammo then
        warn("Ammo not found for", arg2.Name)

        return
    end

    local Handle = arg2:WaitForChild("Handle")
    local Range = arg2:WaitForChild("Range")
    local v9 = arg4.CooldownPad or 0
    local v10 = arg2:WaitForChild("ShootingCooldown").Value + v9
    local Value = arg2:WaitForChild("Damage").Value
    local v12 = 0
    local Value_1 = Ammo.Value
    local Value_2 = Ammo.Value
    local v13 = 0
    arg3:GiveTask(Ammo.Changed:Connect(function(arg5) -- line: 76
        -- upvalues:
        --  [1] Value_2 (ref)
        --  [2] v13 (ref)
        --  [3] v12 (ref)
        --  [4] Value_1 (ref)

        if arg5 < Value_2 then
            v13 = math.max(0, v13 - (Value_2 - arg5))
        end

        Value_2 = arg5

        if os.clock() - v12 > 0.5 then
            v13 = 0
        end

        Value_1 = math.max(0, arg5 - v13)
    end))
    arg3:GiveTask(arg2.Equipped:Connect(function() -- line: 82
        -- upvalues:
        --  [1] Value_2 (ref)
        --  [2] Ammo (copy)
        --  [3] v13 (ref)
        --  [4] Value_1 (ref)

        Value_2 = Ammo.Value
        v13 = 0
        Value_1 = Ammo.Value
    end))
    arg3:GiveTask(arg2.Activated:Connect(function() -- line: 84
        -- upvalues:
        --  [1] LocalPlayer (ref)
        --  [2] v12 (ref)
        --  [3] v10 (copy)
        --  [4] v13 (ref)
        --  [5] Value_2 (ref)
        --  [6] Ammo (copy)
        --  [7] Value_1 (ref)
        --  [8] Handle (copy)
        --  [9] GunHandler_m (ref)
        --  [10] kick (ref)
        --  [11] arg4 (copy)
        --  [12] arg2 (copy)
        --  [13] HttpService (ref)
        --  [14] SkinModules_m (ref)
        --  [15] Range (copy)
        --  [16] Value (copy)
        --  [17] t (ref)
        --  [18] Offsets_m (ref)

        local Character = LocalPlayer.Character
        local clockTime = os.clock()

        if clockTime - v12 < v10 or _G.GUN_COMBAT_TOGGLE then
            return
        end

        if clockTime - v12 > 0.5 and v13 > 0 then
            v13 = 0
            Value_2 = Ammo.Value
            Value_1 = Ammo.Value
        end

        if Value_1 <= 0 then
            local NoAmmo = Handle:FindFirstChild("NoAmmo")

            if NoAmmo then
                NoAmmo:Play()
            end

            return
        end

        if not GunHandler_m.GetCanShoot(Character) then
            return
        end

        v12 = clockTime
        Value_1 -= 1
        v13 += 1
        kick()

        if GunHandler_m.PlayShot then
            pcall(GunHandler_m.PlayShot, Handle)
        end

        local Position = (Handle.CFrame * arg4.Offset).Position
        local v14 = arg2:FindFirstChild("Default")

        if v14 then
            v14 = arg2.Default:FindFirstChild("Mesh")

            if v14 then
                v14 = arg2.Default.Mesh:FindFirstChild("Muzzle")
            end
        end

        local v15 = v14 and v14.WorldPosition or Position
        local v16 = arg2
        local Success_1, Result_1 = pcall(function() -- line: 35
            -- upvalues:
            --  [1] LocalPlayer (ref)
            --  [2] HttpService (ref)
            --  [3] v16 (copy)
            --  [4] SkinModules_m (ref)

            local DataFolder_1 = LocalPlayer:FindFirstChild("DataFolder")
            local v17 = DataFolder_1

            if v17 then
                v17 = DataFolder_1.Information:FindFirstChild("EquipSkins")
            end

            if not v17 then
                return nil
            end

            local decodedValue_1 = HttpService:JSONDecode(v17.Value)
            v17 = decodedValue_1["[Bullet Colors]@" .. v16.Name]
            local v18 = v17 ~= nil and v17 or decodedValue_1["[Bullet Colors]"]

            if v18 and v18 ~= false and SkinModules_m["[Bullet Colors]"] then
                local v19 = SkinModules_m["[Bullet Colors]"][v18]

                if v19 and v19.BorderColor then
                    return typeof(v19.BorderColor[2]) == "ColorSequence" and v19.BorderColor[2] or v19.BorderColor[1]
                end
            end

            return nil
        end)
        v14 = Success_1 and Result_1 or Color3.new(1, 0.94902, 0.352941)
        local v21 = GunHandler_m.GetAim(v15)
        local v22

        if (arg4.Pellets or 1) <= 1 then
            local t_11 = {
                Shooter = Character,
                Handle = nil,
                ForcedOrigin = nil,
                AimPosition = nil,
                BeamColor = nil,
                Range = nil,
                NoAnim = true
            }
            t_11.Handle, t_11.ForcedOrigin = Handle, v15
            t_11.AimPosition, t_11.BeamColor = v15 + v21 * 200, v14
            local Shoot = GunHandler_m.Shoot
            t_11.Range = Range.Value
            local v23
            v22, t_11, v23 = Shoot(t_11)
            arg4.Remote:FireServer(
                "ShootGun",
                Handle,
                v15,
                nil,
                v22,
                t_11,
                v23,
                Range.Value,
                Value
            )

            return
        end

        v22 = t.Offsets[arg4.Spread or "Tactical"] or Offsets_m
        local v27 = v22[math.random(1, #v22)]
        v22 = {}

        for index = 1, arg4.Pellets do
            local v28 = v15 + (v21 - (v27[index] or Vector3.new(0, 0, 0)) * 0.2).Unit * Range.Value
            local t_12 = {
                Shooter = Character,
                Handle = nil,
                AimPosition = nil,
                BeamColor = nil,
                ForcedOrigin = nil,
                Range = nil,
                NoAnim = true
            }
            t_12.Handle, t_12.AimPosition, t_12.BeamColor = Handle, v28, v14
            local Shoot_1 = GunHandler_m.Shoot
            t_12.ForcedOrigin = v15
            t_12.Range = Range.Value
            local v29, v30
            v29, t_12, v30 = Shoot_1(t_12)
            v22[index] = { AimPosition = v28, Result1 = v29, Result2 = t_12, Result3 = v30 }
        end

        arg4.Remote:FireServer(
            "ShootGun",
            Handle,
            v15,
            v22,
            nil,
            nil,
            nil,
            Range.Value,
            Value
        )
    end))
end

return t
