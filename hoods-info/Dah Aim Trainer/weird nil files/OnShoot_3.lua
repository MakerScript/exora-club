local _, v8, v9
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
    require(ReplicatedStorage.Storage.Modules.Dialect.TracersModule)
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
        t_3.LastShot = tick()
        ;(t_3.Tool or u1):SetAttribute("ShotCooldownStarted", t_3.LastShot)
        t_3.Tool = u1

        return t_3
    end

    function t.CanActivate(arg1) -- line: 42
        -- upvalues:
        --  [1] InfoModule_m (copy)

        if arg1.Character:GetAttribute("GodModeNoWeapons") == true then
            return false
        end

        if
            InfoModule_m.CanActivate(arg1.BodyEffects)
            and arg1.Tool:GetAttribute("Ammo") > 0
            and arg1.Tool:GetAttribute("TempAmmo") > 0
        then
            return true
        end

        return false
    end

    function t.Activated(arg2) -- line: 51
        -- upvalues:
        --  [1] ReplicatedStorage (copy)
        --  [2] HttpService (copy)
        --  [3] GunManager_m (copy)
        --  [4] Debris (copy)
        --  [5] TweenService (copy)
        --  [6] ShotSignature_m (copy)

        if
            arg2.Tool:GetAttribute("Cooldown") <= tick() - arg2.LastShot
            and arg2:CanActivate()
            and (arg2.BodyEffects.CanShoot.Value == "" or arg2.Tool.Name == arg2.BodyEffects.CanShoot.Value)
        then
            arg2.LastShot = tick()
            ;(arg2.Tool or Tool):SetAttribute("ShotCooldownStarted", arg2.LastShot)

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

            HttpService:JSONDecode(arg2.DataFolder.Information.EquipSkins.Value)
            local Position = (arg2.Tool.Handle.CFrame * CFrame.new(
                arg2.Tool.Handle.ShootFXGui.StudsOffsetWorldSpace
            )).Position
            local v8 = if arg2.Tool:FindFirstChild("Default") then if arg2.Tool.Default:FindFirstChildOfClass(
                "MeshPart"
            ) then arg2.Tool.Parent:FindFirstChildOfClass("MeshPart"):FindFirstChild("Muzzle") or {
                WorldPosition = Position
            } else { WorldPosition = Position } else { WorldPosition = Position }
            local v9 = v8.WorldPosition + GunManager_m.GetPosition(v8.WorldPosition) * 500

            if _G.MobileShiftLock then
                local Menu = arg2.Menu.Main.Aim.AbsolutePosition.Y
                local Origin = workspace.CurrentCamera:ScreenPointToRay(
                    arg2.Menu.Main.Aim.AbsolutePosition.X,
                    Menu
                ).Origin
                v8 = Origin + workspace.CurrentCamera:ScreenPointToRay(
                    arg2.Menu.Main.Aim.AbsolutePosition.X,
                    arg2.Menu.Main.Aim.AbsolutePosition.Y
                ).Direction * 50 or arg2.Player:GetMouse().Hit.Position
            else
                v8 = arg2.Player:GetMouse().Hit.Position
            end

            local v10 = arg2.Tool.Handle.ShotFired:Clone()
            v10.Volume = HttpService:JSONDecode(
                arg2.Player.DataFolder.Information.SettingsTableNew.Value
            ).Settings.GunSounds or 1
            v10.Parent = arg2.Tool.Handle
            v10:Play()
            Debris:AddItem(v10, 3)

            for index = 1, 5 do
                task.spawn(function() -- line: 87
                    -- upvalues:
                    --  [1] GunManager_m (ref)
                    --  [2] v9 (copy)
                    --  [3] arg2 (copy)
                    --  [4] v8 (copy)
                    --  [5] index (copy)
                    --  [6] ReplicatedStorage (ref)
                    --  [7] HttpService (ref)
                    --  [8] TweenService (ref)
                    --  [9] ShotSignature_m (ref)

                    local DoubleBarrelSG = GunManager_m["[Double-Barrel SG]"]
                    local t_4 = {
                        Position = v9,
                        Player = arg2.Player,
                        Handle = arg2.Tool.Handle,
                        Mouse = nil,
                        Range = 60
                    }
                    local v12 = DoubleBarrelSG[math.random(1, #GunManager_m["[Double-Barrel SG]"])]
                    local v13 = GunManager_m
                    local v15 = arg2.Tool.Handle.CFrame * CFrame.new(
                        arg2.Tool.Handle.ShootFXGui.StudsOffsetWorldSpace
                    ).Position
                    local v16 = v8
                    local v17 = arg2.Tool.Handle.CFrame
                    t_4.Mouse = v15 + (v16 - v17 * CFrame.new(
                        arg2.Tool.Handle.ShootFXGui.StudsOffsetWorldSpace
                    ).Position).Unit * 8 - v12[index]
                    local v19, v20, t_4 = v13:Shoot(t_4)
                    local Tool = arg2.Tool
                    local Position_1 = (arg2.Tool.Handle.CFrame * CFrame.new(
                        arg2.Tool.Handle.ShootFXGui.StudsOffsetWorldSpace
                    )).Position
                    local v23 = v20 and v20.Size or nil
                    local t_5 = { Tool, Position_1, v19, v20, t_4, v23 }

                    if v20 then
                        local v24

                        if v20 then
                            if v20.Parent then
                                v24 = v20.Parent:FindFirstChildOfClass("Humanoid")

                                if not v24 then
                                    if v20 then
                                        if v20.Parent then
                                            if v20.Parent.Parent then
                                                v24 = v20.Parent.Parent:FindFirstChildOfClass(
                                                    "Humanoid"
                                                )

                                                if not v24 then
                                                    v24 = v20 and v20.Parent and v20.Parent.Parent and v20.Parent.Parent.Parent and v20.Parent.Parent.Parent:FindFirstChildOfClass(
                                                        "Humanoid"
                                                    ) or nil
                                                end
                                            else
                                                v24 = v20 and v20.Parent and v20.Parent.Parent and v20.Parent.Parent.Parent and v20.Parent.Parent.Parent:FindFirstChildOfClass(
                                                    "Humanoid"
                                                ) or nil
                                            end
                                        else
                                            v24 = v20 and v20.Parent and v20.Parent.Parent and v20.Parent.Parent.Parent and v20.Parent.Parent.Parent:FindFirstChildOfClass(
                                                "Humanoid"
                                            ) or nil
                                        end
                                    else
                                        v24 = v20 and v20.Parent and v20.Parent.Parent and v20.Parent.Parent.Parent and v20.Parent.Parent.Parent:FindFirstChildOfClass(
                                            "Humanoid"
                                        ) or nil
                                    end
                                end
                            elseif v20 then
                                if v20.Parent then
                                    if v20.Parent.Parent then
                                        v24 = v20.Parent.Parent:FindFirstChildOfClass("Humanoid")

                                        if not v24 then
                                            v24 = v20 and v20.Parent and v20.Parent.Parent and v20.Parent.Parent.Parent and v20.Parent.Parent.Parent:FindFirstChildOfClass(
                                                "Humanoid"
                                            ) or nil
                                        end
                                    else
                                        v24 = v20 and v20.Parent and v20.Parent.Parent and v20.Parent.Parent.Parent and v20.Parent.Parent.Parent:FindFirstChildOfClass(
                                            "Humanoid"
                                        ) or nil
                                    end
                                else
                                    v24 = v20 and v20.Parent and v20.Parent.Parent and v20.Parent.Parent.Parent and v20.Parent.Parent.Parent:FindFirstChildOfClass(
                                        "Humanoid"
                                    ) or nil
                                end
                            else
                                v24 = v20 and v20.Parent and v20.Parent.Parent and v20.Parent.Parent.Parent and v20.Parent.Parent.Parent:FindFirstChildOfClass(
                                    "Humanoid"
                                ) or nil
                            end
                        elseif v20 then
                            if v20.Parent then
                                if v20.Parent.Parent then
                                    v24 = v20.Parent.Parent:FindFirstChildOfClass("Humanoid")

                                    if not v24 then
                                        v24 = v20 and v20.Parent and v20.Parent.Parent and v20.Parent.Parent.Parent and v20.Parent.Parent.Parent:FindFirstChildOfClass(
                                            "Humanoid"
                                        ) or nil
                                    end
                                else
                                    v24 = v20 and v20.Parent and v20.Parent.Parent and v20.Parent.Parent.Parent and v20.Parent.Parent.Parent:FindFirstChildOfClass(
                                        "Humanoid"
                                    ) or nil
                                end
                            else
                                v24 = v20 and v20.Parent and v20.Parent.Parent and v20.Parent.Parent.Parent and v20.Parent.Parent.Parent:FindFirstChildOfClass(
                                    "Humanoid"
                                ) or nil
                            end
                        else
                            v24 = v20 and v20.Parent and v20.Parent.Parent and v20.Parent.Parent.Parent and v20.Parent.Parent.Parent:FindFirstChildOfClass(
                                "Humanoid"
                            ) or nil
                        end

                        if
                            v24 ~= nil
                            and v24:IsDescendantOf(arg2.PlayersFolder)
                            and not arg2.Player.Character.BodyEffects["K.O"].Value
                        then
                            require(ReplicatedStorage.Storage.Modules.Dialect.Blood).BloodFX(
                                arg2.Player,
                                v19,
                                HttpService:JSONDecode(arg2.DataFolder.Information.Equipped.Value).BloodFX
                            )

                            if not _G.DisableHitmarker then
                                arg2.Player.PlayerGui:WaitForChild("Menu").Main.Aim.Hitmarker.ImageTransparency = 0
                                TweenService:Create(
                                    arg2.Player.PlayerGui:WaitForChild("Menu").Main.Aim:FindFirstChild(
                                        "Hitmarker"
                                    ),
                                    TweenInfo.new(0.15),
                                    { ImageTransparency = 1 }
                                ):Play()
                            end
                        end
                    end

                    task.spawn(function() -- line: 114
                        -- upvalues:
                        --  [1] arg2 (ref)
                        --  [2] ShotSignature_m (ref)
                        --  [3] t_5 (copy)

                        local t_6 = { Args = ShotSignature_m(t_5), Table = t_5 }
                        arg2.Tool.Response:InvokeServer(t_6)
                    end)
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
