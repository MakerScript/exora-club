local v14, v34, v50, v51, _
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
        t_3.PlayersFolder = ReplicatedStorage.Storage.Remotes.PlayersFolder:InvokeServer()
        t_3.Menu = t_3.Player.PlayerGui:WaitForChild("Menu")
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
                local Tool = arg2.Tool
                local Tool_1 = arg2.Tool
                Tool = Tool:GetAttribute("TempAmmo")
                Tool_1:SetAttribute("TempAmmo", Tool - 1)
                local Tool_2 = arg2.Tool
                local Tool_3 = arg2.Tool
                Tool_2 = Tool_2:GetAttribute("Ammo")
                Tool_3:SetAttribute("Ammo", Tool_2 - 1)
            end

            local v7

            if _G.MobileShiftLock then
                local Menu = arg2.Menu.Main.Aim.AbsolutePosition.X
                local Menu_1 = arg2.Menu.Main.Aim.AbsolutePosition.Y
                local v6 = workspace.CurrentCamera
                local Menu_2 = arg2.Menu.Main.Aim.AbsolutePosition.X
                local Menu_3 = arg2.Menu.Main.Aim.AbsolutePosition.Y
                local Origin = workspace.CurrentCamera:ScreenPointToRay(Menu, Menu_1).Origin
                v6 = v6:ScreenPointToRay(Menu_2, Menu_3)
                v6 = v6.Direction
                v7 = Origin + v6 * 50 or arg2.Player:GetMouse().Hit.Position
            else
                v7 = arg2.Player:GetMouse().Hit.Position
            end

            local decodedValue = HttpService:JSONDecode(
                arg2.DataFolder.Information.EquipSkins.Value
            )
            local Tool_4 = arg2.Tool.Handle.CFrame
            local Position = (Tool_4 * CFrame.new(arg2.Tool.Handle.ShootFXGui.StudsOffsetWorldSpace)).Position
            local Tool_6 = arg2.Tool:FindFirstChild("Default")
            local v10

            if Tool_6 then
                if arg2.Tool.Default:FindFirstChildOfClass("MeshPart") then
                    v10 = arg2.Tool.Parent:FindFirstChildOfClass("MeshPart"):FindFirstChild(
                        "Muzzle"
                    ) or { WorldPosition = Position }
                else
                    v10 = { WorldPosition = Position }
                end
            else
                v10 = { WorldPosition = Position }
            end

            local v14 = v10.WorldPosition + GunManager_m.GetPosition(v10.WorldPosition) * 500
            v10 = arg2.Tool.Handle.ShotFired:Clone()
            local v17

            if TracersModule_m[arg2.Tool.Name][decodedValue[arg2.Tool.Name]] then
                v17 = TracersModule_m[arg2.Tool.Name][decodedValue[arg2.Tool.Name]].SoundId or "rbxassetid://3855292863"
            else
                v17 = "rbxassetid://3855292863"
            end

            v10.SoundId = v17
            local GunSounds = HttpService:JSONDecode(
                arg2.Player.DataFolder.Information.SettingsTableNew.Value
            ).Settings.GunSounds
            v10.Volume = GunSounds or 1
            local v21

            if TracersModule_m[arg2.Tool.Name][decodedValue[arg2.Tool.Name]] then
                v21 = TracersModule_m[arg2.Tool.Name][decodedValue[arg2.Tool.Name]].Speed or 1
            else
                v21 = 1
            end

            v10.PlaybackSpeed = v21
            v21 = arg2.Tool.Handle
            v10.Parent = v21
            v10:Play()
            Debris:AddItem(v10, 3)
            local t_13 = table.create(5)
            local t_4 = {}
            local v35, v39

            for index = 1, 5, 1 do
                local DoubleBarrelSG = GunManager_m["[Double-Barrel SG]"]
                local v27 = GunManager_m
                local v28 = {
                    Position = v14,
                    Player = arg2.Player,
                    Handle = arg2.Tool.Handle,
                    Mouse = nil,
                    EmitMuzzle = nil,
                    Range = 85
                }
                local v29 = DoubleBarrelSG[math.random(1, #GunManager_m["[Double-Barrel SG]"])]
                local v31 = arg2.Tool.Handle.CFrame * CFrame.new(
                    arg2.Tool.Handle.ShootFXGui.StudsOffsetWorldSpace
                ).Position
                local v32 = arg2.Tool.Handle.CFrame
                local v33 = v31 + (v7 - v32 * CFrame.new(
                    arg2.Tool.Handle.ShootFXGui.StudsOffsetWorldSpace
                ).Position).Unit * 8 - v29[index]
                v28.Mouse = v33
                v33 = index == 1
                v28.EmitMuzzle = v33
                local v34, v35, v28 = v27:Shoot(v28)
                local _ = {}
                local Tool_9 = arg2.Tool
                local Position_1 = (arg2.Tool.Handle.CFrame * CFrame.new(
                    arg2.Tool.Handle.ShootFXGui.StudsOffsetWorldSpace
                )).Position
                local v38 = v35 and v35.Size or nil
                local t_6 = { Tool_9, Position_1, v34, v35, v28, v38, index }
                v28 = nil

                if v35 then
                    if v35 then
                        if v35.Parent then
                            v39 = v35.Parent:FindFirstChildOfClass("Humanoid")

                            if not v39 then
                                if v35 then
                                    if v35.Parent then
                                        if v35.Parent.Parent then
                                            v39 = v35.Parent.Parent:FindFirstChildOfClass(
                                                "Humanoid"
                                            )

                                            if not v39 then
                                                v39 = v35 and v35.Parent and v35.Parent.Parent and v35.Parent.Parent.Parent and v35.Parent.Parent.Parent:FindFirstChildOfClass(
                                                    "Humanoid"
                                                ) or nil
                                            end
                                        else
                                            v39 = v35 and v35.Parent and v35.Parent.Parent and v35.Parent.Parent.Parent and v35.Parent.Parent.Parent:FindFirstChildOfClass(
                                                "Humanoid"
                                            ) or nil
                                        end
                                    else
                                        v39 = v35 and v35.Parent and v35.Parent.Parent and v35.Parent.Parent.Parent and v35.Parent.Parent.Parent:FindFirstChildOfClass(
                                            "Humanoid"
                                        ) or nil
                                    end
                                else
                                    v39 = v35 and v35.Parent and v35.Parent.Parent and v35.Parent.Parent.Parent and v35.Parent.Parent.Parent:FindFirstChildOfClass(
                                        "Humanoid"
                                    ) or nil
                                end
                            end
                        elseif v35 then
                            if v35.Parent then
                                if v35.Parent.Parent then
                                    v39 = v35.Parent.Parent:FindFirstChildOfClass("Humanoid")

                                    if not v39 then
                                        v39 = v35 and v35.Parent and v35.Parent.Parent and v35.Parent.Parent.Parent and v35.Parent.Parent.Parent:FindFirstChildOfClass(
                                            "Humanoid"
                                        ) or nil
                                    end
                                else
                                    v39 = v35 and v35.Parent and v35.Parent.Parent and v35.Parent.Parent.Parent and v35.Parent.Parent.Parent:FindFirstChildOfClass(
                                        "Humanoid"
                                    ) or nil
                                end
                            else
                                v39 = v35 and v35.Parent and v35.Parent.Parent and v35.Parent.Parent.Parent and v35.Parent.Parent.Parent:FindFirstChildOfClass(
                                    "Humanoid"
                                ) or nil
                            end
                        else
                            v39 = v35 and v35.Parent and v35.Parent.Parent and v35.Parent.Parent.Parent and v35.Parent.Parent.Parent:FindFirstChildOfClass(
                                "Humanoid"
                            ) or nil
                        end
                    elseif v35 then
                        if v35.Parent then
                            if v35.Parent.Parent then
                                v39 = v35.Parent.Parent:FindFirstChildOfClass("Humanoid")

                                if not v39 then
                                    v39 = v35 and v35.Parent and v35.Parent.Parent and v35.Parent.Parent.Parent and v35.Parent.Parent.Parent:FindFirstChildOfClass(
                                        "Humanoid"
                                    ) or nil
                                end
                            else
                                v39 = v35 and v35.Parent and v35.Parent.Parent and v35.Parent.Parent.Parent and v35.Parent.Parent.Parent:FindFirstChildOfClass(
                                    "Humanoid"
                                ) or nil
                            end
                        else
                            v39 = v35 and v35.Parent and v35.Parent.Parent and v35.Parent.Parent.Parent and v35.Parent.Parent.Parent:FindFirstChildOfClass(
                                "Humanoid"
                            ) or nil
                        end
                    else
                        v39 = v35 and v35.Parent and v35.Parent.Parent and v35.Parent.Parent.Parent and v35.Parent.Parent.Parent:FindFirstChildOfClass(
                            "Humanoid"
                        ) or nil
                    end

                    v28 = v39

                    if
                        v28 ~= nil
                        and v28:IsDescendantOf(arg2.PlayersFolder)
                        and not arg2.Player.Character.BodyEffects["K.O"].Value
                    then
                        task.defer(function() -- line: 114
                            -- upvalues:
                            --  [1] ReplicatedStorage (ref)
                            --  [2] arg2 (copy)
                            --  [3] v34 (copy)
                            --  [4] HttpService (ref)

                            require(ReplicatedStorage.Storage.Modules.Dialect.Blood).BloodFX(
                                arg2.Player,
                                v34,
                                HttpService:JSONDecode(arg2.DataFolder.Information.Equipped.Value).BloodFX
                            )
                        end)

                        if not _G.DisableHitmarker then
                            arg2.Menu.Main.Aim.Hitmarker.ImageTransparency = 0
                            TweenService:Create(
                                arg2.Menu.Main.Aim:FindFirstChild("Hitmarker"),
                                TweenInfo.new(0.15),
                                { ImageTransparency = 1 }
                            ):Play()
                        end
                    else
                        v28 = nil
                    end
                end

                t_13[index] = { Args = t_6, Humanoid = v28, Position = v34 }
            end

            v14 = t_13[5] and t_13[5].Args[3] or Position
            v7 = (Position - v14).Magnitude
            v14 = if not (v7 > 67) then if not (v7 > 46) then 1 else if not (v7 <= 67) then 1 else 1.4 else if not (v7 <= 80) then if not (v7 > 46) then 1 else if not (v7 <= 67) then 1 else 1.4 else 2.4
            local v44 = arg2.Tool:GetAttribute("Damage") / v14
            v14 = {}

            for _, val in next, t_13 do
                if val.Humanoid then
                    local v47 = GunManager_m:PredictDamage(val.Humanoid, v44)

                    if v47 then
                        val.PredictionId = v47.Id
                        table.insert(t_4, { Prediction = v47, Humanoid = val.Humanoid })

                        if v47.DisplayDamage > 0 then
                            local v48 = v14[val.Humanoid]

                            if not v48 then
                                v48 = {
                                    Damage = 0,
                                    Position = val.Position,
                                    Type = v47.DisplayType
                                }
                                v14[val.Humanoid] = v48
                            end

                            v48.Damage += v47.DisplayDamage

                            if v47.DisplayType == "Normal" then
                                v48.Type = "Normal"
                            end
                        end
                    end
                end
            end

            task.defer(function() -- line: 163
                -- upvalues:
                --  [1] v14 (copy)
                --  [2] GunManager_m (ref)

                for _, val_1 in next, v14 do
                    GunManager_m:CreateDamageNumber(val_1.Position, val_1.Damage, val_1.Type, val_1)
                end
            end)
            local v50 = 0
            local v51 = nil

            local function ReconcilePellets() -- line: 172
                -- upvalues:
                --  [1] v51 (ref)
                --  [2] t_4 (copy)
                --  [3] GunManager_m (ref)

                local t_10 = {}
                local t_11 = {}

                if v51 then
                    for _, val_2 in next, v51 do
                        if typeof(val_2) == "table" and typeof(val_2.Humanoid) == "Instance" then
                            t_10[val_2.Humanoid] = val_2
                        end
                    end
                end

                for _, val_3 in next, t_4 do
                    local v52 = t_11[val_3.Humanoid] or {}
                    t_11[val_3.Humanoid] = v52
                    table.insert(t_11[val_3.Humanoid], val_3.Prediction)
                end

                for key_4, val_4 in next, t_11 do
                    GunManager_m:ReconcileDamageBatch(val_4, t_10[key_4])
                end
            end

            for _, val_5 in next, t_13 do
                task.spawn(function() -- line: 197
                    -- upvalues:
                    --  [1] arg2 (copy)
                    --  [2] ShotSignature_m (ref)
                    --  [3] val_5 (copy)
                    --  [4] v51 (ref)
                    --  [5] v50 (ref)
                    --  [6] t_13 (copy)
                    --  [7] ReconcilePellets (copy)

                    local Success, Result = pcall(function() -- line: 198
                        -- upvalues:
                        --  [1] arg2 (ref)
                        --  [2] ShotSignature_m (ref)
                        --  [3] val_5 (ref)

                        local t_12 = {
                            Args = ShotSignature_m(val_5.Args),
                            Table = val_5.Args,
                            PredictionId = val_5.PredictionId
                        }

                        return arg2.Tool.Response:InvokeServer(t_12)
                    end)

                    if Success and typeof(Result) == "table" then
                        v51 = Result
                    end

                    v50 += 1

                    if v50 == #t_13 then
                        ReconcilePellets()
                    end
                end)
            end
        end
    end
end)()) do
    break
end

if nil then
    warn("Property of DAT LLC")
end

return t
