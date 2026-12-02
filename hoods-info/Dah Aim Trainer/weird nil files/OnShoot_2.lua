local v15, v7, _
local t = {}
t.__index = t

for _ = 1, setmetatable({}, {
    __call = function(...) --[[ __call ]] -- line: 7
        return 1
    end
})((function() -- line: 7
    -- upvalues:
    --  [1] t (copy)

    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local TweenService = game:GetService("TweenService")
    local HttpService = game:GetService("HttpService")
    game:GetService("RunService")
    local Players = game:GetService("Players")
    local Debris = game:GetService("Debris")
    local GunManager_m = require(ReplicatedStorage.Storage.Modules.Dialect.GunManager)
    local InfoModule_m = require(ReplicatedStorage.Storage.Modules.InfoModule)
    local TracersModule_m = require(ReplicatedStorage.Storage.Modules.Dialect.TracersModule)
    local ShotSignature_m = require(ReplicatedStorage.Storage.Modules.Dialect.ShotSignature)

    function t.new(u1: userdata) -- line: 25
        -- upvalues:
        --  [1] t (ref)
        --  [2] Players (copy)
        --  [3] ReplicatedStorage (copy)

        local t_3 = setmetatable({}, t)
        t_3.Player = Players.LocalPlayer
        t_3.Character = t_3.Player.Character or t_3.Player.CharacterAdded:Wait()
        t_3.DataFolder = t_3.Player:WaitForChild("DataFolder")
        t_3.BodyEffects = t_3.Character:WaitForChild("BodyEffects")
        t_3.Menu = t_3.Player.PlayerGui:WaitForChild("Menu")
        t_3.PlayersFolder = require(ReplicatedStorage.Storage.Modules.PlayersPath).PlayerFolder
        t_3.Connection = nil
        t_3.LastShot = u1:GetAttribute("ShotCooldownStarted") or -math.huge
        t_3.Tool = u1

        return t_3
    end

    function t.CanActivate(arg1) -- line: 42
        -- upvalues:
        --  [1] InfoModule_m (copy)

        if arg1.Character:GetAttribute("GodModeNoWeapons") == true then
            return false
        end

        if InfoModule_m.CanActivate(arg1.BodyEffects, nil, arg1.Tool.Name) then
            return true
        end

        return false
    end

    function t.Activated(arg2) -- line: 51
        -- upvalues:
        --  [1] InfoModule_m (copy)
        --  [2] ReplicatedStorage (copy)
        --  [3] HttpService (copy)
        --  [4] GunManager_m (copy)
        --  [5] TracersModule_m (copy)
        --  [6] Debris (copy)
        --  [7] TweenService (copy)
        --  [8] ShotSignature_m (copy)

        if
            arg2.Tool:GetAttribute("Cooldown") <= tick() - arg2.LastShot
            and arg2:CanActivate()
            and InfoModule_m.CanFireWithWeaponLock(arg2.Tool.Name, arg2.BodyEffects.CanShoot.Value)
        then
            arg2.LastShot = tick()
            arg2.Tool:SetAttribute("ShotCooldownStarted", arg2.LastShot)

            if if game.PlaceId == ReplicatedStorage.Storage.GameValues.Reload.Value then not (arg2.Tool:GetAttribute(
                "Ammo"
            ) ~= 0) else if ReplicatedStorage.Storage.GameValues["Reload?"].Value then not (arg2.Tool:GetAttribute(
                "Ammo"
            ) ~= 0) else arg2.Player:GetAttribute("DuelReload") and not (arg2.Tool:GetAttribute(
                "Ammo"
            ) ~= 0) then
                arg2.Tool.Handle.EmptyChamber:Play()

                return
            end

            if if game.PlaceId == ReplicatedStorage.Storage.GameValues.Reload.Value then not (arg2.Tool:GetAttribute(
                "Ammo"
            ) == 0) else if ReplicatedStorage.Storage.GameValues["Reload?"].Value then not (arg2.Tool:GetAttribute(
                "Ammo"
            ) == 0) else arg2.Player:GetAttribute("DuelReload") and not (arg2.Tool:GetAttribute(
                "Ammo"
            ) == 0) then
                arg2.Tool:SetAttribute("TempAmmo", arg2.Tool:GetAttribute("TempAmmo") - 1)
                arg2.Tool:SetAttribute("Ammo", arg2.Tool:GetAttribute("Ammo") - 1)
            end

            local v4 = _G.MobileShiftLock and workspace.CurrentCamera.CFrame.Position + workspace.CurrentCamera.CFrame.LookVector * 60 or arg2.Player:GetMouse().Hit.Position
            local Value = arg2.DataFolder.Information.EquipSkins.Value

            if Value ~= arg2.skinsraw then
                arg2.skinsraw = Value
                arg2.skins = HttpService:JSONDecode(Value)
            end

            local Skins = arg2.skins
            local Position = (arg2.Tool.Handle.CFrame * CFrame.new(
                arg2.Tool.Handle.ShootFXGui.StudsOffsetWorldSpace
            )).Position
            local v6 = if arg2.Tool:FindFirstChild("Default") then if arg2.Tool.Default:FindFirstChildOfClass(
                "MeshPart"
            ) then arg2.Tool.Parent:FindFirstChildOfClass("MeshPart"):FindFirstChild("Muzzle") or {
                WorldPosition = Position
            } else { WorldPosition = Position } else { WorldPosition = Position }
            local v7 = v6.WorldPosition
            local v8 = v6.WorldPosition + GunManager_m.GetPosition(v7) * 500
            v6 = arg2.Tool.Handle.ShotFired:Clone()
            v7 = TracersModule_m
            local v9 = v7[arg2.Tool.Name]
            v7 = Skins[arg2.Tool.Name]
            local v11

            if v9[v7] then
                v7 = arg2.Tool.Name
                local v10 = TracersModule_m[v7]
                v7 = arg2.Tool.Name
                v11 = v10[Skins[v7]].SoundId or "rbxassetid://1583819337"
            else
                v11 = "rbxassetid://1583819337"
            end

            v6.SoundId = v11
            v7 = TracersModule_m
            local v12 = v7[arg2.Tool.Name]
            v7 = Skins[arg2.Tool.Name]
            v6.PlaybackSpeed = v12[v7] and TracersModule_m[arg2.Tool.Name][Skins[arg2.Tool.Name]].Speed or 1
            local Value_1 = arg2.DataFolder.Information.SettingsTableNew.Value

            if Value_1 ~= arg2.settsraw then
                arg2.settsraw = Value_1
                arg2.setts = HttpService:JSONDecode(Value_1)
            end

            v6.Volume = arg2.setts.Settings.GunSounds or 1
            v6.Parent = arg2.Tool.Handle
            v6:Play()
            v7 = 3
            Debris:AddItem(v6, v7)
            local v13 = { Position = v8, Player = nil, Handle = nil, Mouse = nil, Range = 250 }
            v7 = arg2.Player
            local v14 = GunManager_m
            v13.Player = v7
            v7 = arg2.Tool.Handle
            v13.Handle = v7
            v13.Mouse = v4
            local v15, v16, v13 = v14:Shoot(v13)
            v7 = arg2.Tool
            local Position_1 = (arg2.Tool.Handle.CFrame * CFrame.new(
                arg2.Tool.Handle.ShootFXGui.StudsOffsetWorldSpace
            )).Position
            local v19 = v16 and v16.Size or nil
            local t_4 = { v7, Position_1, v15, v16, v13, v19 }
            v7 = nil

            if v16 then
                if v16 then
                    if v16.Parent then
                        v13 = v16.Parent:FindFirstChildOfClass("Humanoid")

                        if not v13 then
                            if v16 then
                                if v16.Parent then
                                    if v16.Parent.Parent then
                                        v13 = v16.Parent.Parent:FindFirstChildOfClass("Humanoid")

                                        if not v13 then
                                            v13 = v16 and v16.Parent and v16.Parent.Parent and v16.Parent.Parent.Parent and v16.Parent.Parent.Parent:FindFirstChildOfClass(
                                                "Humanoid"
                                            ) or nil
                                        end
                                    else
                                        v13 = v16 and v16.Parent and v16.Parent.Parent and v16.Parent.Parent.Parent and v16.Parent.Parent.Parent:FindFirstChildOfClass(
                                            "Humanoid"
                                        ) or nil
                                    end
                                else
                                    v13 = v16 and v16.Parent and v16.Parent.Parent and v16.Parent.Parent.Parent and v16.Parent.Parent.Parent:FindFirstChildOfClass(
                                        "Humanoid"
                                    ) or nil
                                end
                            else
                                v13 = v16 and v16.Parent and v16.Parent.Parent and v16.Parent.Parent.Parent and v16.Parent.Parent.Parent:FindFirstChildOfClass(
                                    "Humanoid"
                                ) or nil
                            end
                        end
                    elseif v16 then
                        if v16.Parent then
                            if v16.Parent.Parent then
                                v13 = v16.Parent.Parent:FindFirstChildOfClass("Humanoid")

                                if not v13 then
                                    v13 = v16 and v16.Parent and v16.Parent.Parent and v16.Parent.Parent.Parent and v16.Parent.Parent.Parent:FindFirstChildOfClass(
                                        "Humanoid"
                                    ) or nil
                                end
                            else
                                v13 = v16 and v16.Parent and v16.Parent.Parent and v16.Parent.Parent.Parent and v16.Parent.Parent.Parent:FindFirstChildOfClass(
                                    "Humanoid"
                                ) or nil
                            end
                        else
                            v13 = v16 and v16.Parent and v16.Parent.Parent and v16.Parent.Parent.Parent and v16.Parent.Parent.Parent:FindFirstChildOfClass(
                                "Humanoid"
                            ) or nil
                        end
                    else
                        v13 = v16 and v16.Parent and v16.Parent.Parent and v16.Parent.Parent.Parent and v16.Parent.Parent.Parent:FindFirstChildOfClass(
                            "Humanoid"
                        ) or nil
                    end
                elseif v16 then
                    if v16.Parent then
                        if v16.Parent.Parent then
                            v13 = v16.Parent.Parent:FindFirstChildOfClass("Humanoid")

                            if not v13 then
                                v13 = v16 and v16.Parent and v16.Parent.Parent and v16.Parent.Parent.Parent and v16.Parent.Parent.Parent:FindFirstChildOfClass(
                                    "Humanoid"
                                ) or nil
                            end
                        else
                            v13 = v16 and v16.Parent and v16.Parent.Parent and v16.Parent.Parent.Parent and v16.Parent.Parent.Parent:FindFirstChildOfClass(
                                "Humanoid"
                            ) or nil
                        end
                    else
                        v13 = v16 and v16.Parent and v16.Parent.Parent and v16.Parent.Parent.Parent and v16.Parent.Parent.Parent:FindFirstChildOfClass(
                            "Humanoid"
                        ) or nil
                    end
                else
                    v13 = v16 and v16.Parent and v16.Parent.Parent and v16.Parent.Parent.Parent and v16.Parent.Parent.Parent:FindFirstChildOfClass(
                        "Humanoid"
                    ) or nil
                end

                if
                    v13 ~= nil
                    and v13:IsDescendantOf(arg2.PlayersFolder)
                    and not arg2.Player.Character.BodyEffects["K.O"].Value
                then
                    v7 = GunManager_m:PredictDamage(v13, arg2.Tool:GetAttribute("Damage"))

                    if v7 and v7.DisplayDamage > 0 then
                        task.defer(function() -- line: 119
                            -- upvalues:
                            --  [1] GunManager_m (ref)
                            --  [2] v15 (copy)
                            --  [3] v7 (ref)

                            GunManager_m:CreateDamageNumber(
                                v15,
                                v7.DisplayDamage,
                                v7.DisplayType,
                                v7
                            )
                        end)
                    end

                    local Value_2 = arg2.DataFolder.Information.Equipped.Value

                    if Value_2 ~= arg2.eqpraw then
                        arg2.eqpraw = Value_2
                        arg2.eqp = HttpService:JSONDecode(Value_2)
                    end

                    task.defer(function() -- line: 130
                        -- upvalues:
                        --  [1] ReplicatedStorage (ref)
                        --  [2] arg2 (copy)
                        --  [3] v15 (copy)

                        require(ReplicatedStorage.Storage.Modules.Dialect.Blood).BloodFX(
                            arg2.Player,
                            v15,
                            arg2.eqp.BloodFX
                        )
                    end)

                    if not _G.DisableHitmarker then
                        local Menu = arg2.Menu
                        Menu.Main.Aim.Hitmarker.ImageTransparency = 0
                        TweenService:Create(
                            Menu.Main.Aim:FindFirstChild("Hitmarker"),
                            TweenInfo.new(0.15),
                            { ImageTransparency = 1 }
                        ):Play()
                    end
                end
            end

            task.spawn(function() -- line: 143
                -- upvalues:
                --  [1] arg2 (copy)
                --  [2] ShotSignature_m (ref)
                --  [3] t_4 (copy)
                --  [4] v7 (ref)
                --  [5] GunManager_m (ref)

                local Success, Result = pcall(function() -- line: 144
                    -- upvalues:
                    --  [1] arg2 (ref)
                    --  [2] ShotSignature_m (ref)
                    --  [3] t_4 (ref)
                    --  [4] v7 (ref)

                    local t_5 = { Args = ShotSignature_m(t_4), Table = t_4, PredictionId = nil }
                    local Response = arg2.Tool.Response
                    local v22 = v7 and v7.Id
                    t_5.PredictionId = v22

                    return Response:InvokeServer(t_5)
                end)

                if v7 then
                    GunManager_m:ReconcileDamage(v7, Success and Result or nil)
                end
            end)
        end
    end
end)()) do
    break
end

if nil then
    warn("Property of DAT LLC")
end

return t
