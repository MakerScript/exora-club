-- Script Path: game:GetService("ReplicatedStorage").Modules.GunHandler
-- Took 0.06s to decompile.
-- Executor: Madium (2.0.0)

local t = {
    "[Shotgun]",
    "[Drum-Shotgun]",
    "[Rifle]",
    "[TacticalShotgun]",
    "[AR]",
    "[AUG]",
    "[AK47]",
    "[LMG]",
    "[SilencerAR]"
}
local t_1 = { Brainrot = "All" }
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local CurrentCamera = workspace.CurrentCamera
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local mouse = LocalPlayer:GetMouse()
local v1 = LocalPlayer.Character
local SkinAssets = ReplicatedStorage.SkinAssets

if not v1 then
    v1 = LocalPlayer.CharacterAdded:Wait()
end

local animationTrack = LocalPlayer.Character:WaitForChild("Humanoid").Animator:LoadAnimation(
    ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("Shoot")
)
local animationTrack_1 = LocalPlayer.Character:WaitForChild("Humanoid").Animator:LoadAnimation(
    ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("ShootLeft")
)
local animationTrack_2 = LocalPlayer.Character:WaitForChild("Humanoid").Animator:LoadAnimation(
    ReplicatedStorage.Animations.GunCombat.ShootRight
)
local animationTrack_3 = LocalPlayer.Character:WaitForChild("Humanoid").Animator:LoadAnimation(
    ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("AimShoot")
)
local serverTimestamp = workspace:GetServerTimeNow()
local GunSoundPlay_m = require(ReplicatedStorage:WaitForChild("GunSoundPlay"))
local BulletColors_m = require(
    ReplicatedStorage:WaitForChild("Modules"):WaitForChild("BulletColors")
)
local t_2 = { ["[Double-Barrel SG]"] = true, ["[Revolver]"] = true, ["[TacticalShotgun]"] = true }

local function u78(arg1, arg2) -- line: 46
    -- upvalues:
    --  [1] t_2 (copy)
    --  [2] HttpService (copy)
    --  [3] BulletColors_m (copy)

    if not t_2[arg2] or not arg1 then
        return nil
    end

    local DataFolder = arg1:FindFirstChild("DataFolder")
    local v4 = DataFolder

    if v4 then
        v4 = DataFolder:FindFirstChild("BulletColors")
    end

    if not v4 then
        return nil
    end

    local Success, Result = pcall(function() -- line: 62
        -- upvalues:
        --  [1] HttpService (ref)
        --  [2] v4 (copy)

        return HttpService:JSONDecode(v4.Value)
    end)

    if not Success or type(Result) ~= "table" then
        return nil
    end

    local v5 = Result[arg2] or "Default"

    if v5 == "Default" then
        return nil
    end

    return BulletColors_m[v5]
end

local function u80(arg3, arg4) -- line: 79
    -- upvalues:
    --  [1] u80 (copy)

    if not arg3 or not arg4 then
        return
    end

    local Value = arg4.Keypoints[#arg4.Keypoints].Value

    if arg3:IsA("Beam") or arg3:IsA("Trail") then
        arg3.Color = arg4
    elseif arg3:IsA("ParticleEmitter") then
        arg3.Color = arg4
    elseif arg3:IsA("BasePart") then
        arg3.Color = Value
    end

    for _, descendant in ipairs(arg3:GetDescendants()) do
        if
            descendant:IsA("Beam")
            or descendant:IsA("Trail")
            or descendant:IsA("ParticleEmitter")
            or descendant:IsA("BasePart")
        then
            u80(descendant, arg4)
        end
    end
end

local function u23(arg5, arg6) -- line: 105
    if arg6 == 0 then
        return arg5.Keypoints[1].Value
    end

    if arg6 == 1 then
        return arg5.Keypoints[#arg5.Keypoints].Value
    end

    for index = 1, #arg5.Keypoints - 1 do
        local v7 = arg5.Keypoints[index]
        local v8 = arg5.Keypoints[index + 1]

        if arg6 >= v7.Time and arg6 < v8.Time then
            local v9 = (arg6 - v7.Time) / (v8.Time - v7.Time)

            return Color3.new(
                (v8.Value.R - v7.Value.R) * v9 + v7.Value.R,
                (v8.Value.G - v7.Value.G) * v9 + v7.Value.G,
                (v8.Value.B - v7.Value.B) * v9 + v7.Value.B
            )
        end
    end
end

function _G.Notification(arg7) -- line: 123
    -- upvalues:
    --  [1] LocalPlayer (copy)

    task.spawn(function() -- line: 124
        -- upvalues:
        --  [1] arg7 (copy)
        --  [2] LocalPlayer (ref)

        local TextLabel = Instance.new("TextLabel")
        TextLabel.Size = UDim2.new(1, 0, 1, 0)
        TextLabel.BackgroundColor3 = Color3.new(0.192157, 0.192157, 0.192157)
        TextLabel.BackgroundTransparency = 0
        TextLabel.Text = arg7
        TextLabel.TextColor3 = Color3.new(0.956863, 0.956863, 0.956863)
        TextLabel.TextStrokeTransparency = 0
        TextLabel.TextStrokeColor3 = Color3.new(0.184314, 0.184314, 0.184314)
        TextLabel.TextSize = 30
        TextLabel.ZIndex = 10
        TextLabel.Font = Enum.Font.Oswald
        TextLabel.Parent = LocalPlayer.PlayerGui.MainScreenGui.Notified
        wait(1.5)
        game:GetService("TweenService"):Create(
            TextLabel,
            TweenInfo.new(2, Enum.EasingStyle.Linear),
            { TextTransparency = 1, TextStrokeTransparency = 1 }
        ):Play()
        wait(0.5)
        TextLabel:Destroy()
    end)
end

local function u25(arg8) -- line: 147
    -- upvalues:
    --  [1] v1 (copy)
    --  [2] LocalPlayer (copy)
    --  [3] animationTrack (ref)
    --  [4] ReplicatedStorage (copy)
    --  [5] animationTrack_1 (ref)
    --  [6] animationTrack_2 (ref)
    --  [7] animationTrack_3 (ref)
    --  [8] t (copy)

    if v1 ~= LocalPlayer.Character then
        animationTrack = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage.Animations.GunCombat.Shoot
        )
        animationTrack_1 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage.Animations.GunCombat.ShootLeft
        )
        animationTrack_2 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage.Animations.GunCombat.ShootRight
        )
        animationTrack_3 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage.Animations.GunCombat.AimShoot
        )
    end

    if
        LocalPlayer:GetAttribute("Aimed")
        or LocalPlayer:GetAttribute("MobleAimingIn")
        or table.find(t, arg8.Parent.Name)
    then
        animationTrack_3:Play()

        return
    end

    if arg8:GetAttribute("DualWield") then
        animationTrack_1:Play()
        animationTrack_2:Play()

        return
    end

    animationTrack:Play()
end

shared.playerShot = u25

local _ = function(arg9, arg10, arg11) --[[ __set_list ]] -- line: 176
    arg9[arg10] = arg11
end

local t_4 = {
    getCanShoot = require(script.CanShoot),
    getAim = function(arg12, arg13) -- line: 181
        -- upvalues:
        --  [1] LocalPlayer (copy)
        --  [2] mouse (copy)
        --  [3] CurrentCamera (copy)

        local Character = LocalPlayer.Character

        if Character then
            local BodyEffects = Character:FindFirstChild("BodyEffects")

            if BodyEffects then
                local Lock = BodyEffects:FindFirstChild("Lock")

                if Lock and Lock.Value then
                    local v10 = Lock.Value.Position - arg12

                    return v10.Unit, v10.Magnitude
                end
            end
        end

        local v11

        if
            not LocalPlayer:GetAttribute("MobileShiftLock")
            and not LocalPlayer:GetAttribute("MobleAimingIn")
        then
            if mouse.Target then
                v11 = mouse.Hit.p
            else
                local v12 = CurrentCamera.CFrame
                local v13 = v12.p + v12.LookVector * (arg13 or 200)
                local LookVector = v12.LookVector
                local ray = CurrentCamera:ScreenPointToRay(mouse.X, mouse.Y)
                local Origin = ray.Origin
                local Direction = ray.Direction
                v11 = Origin + Direction * ((v13 - Origin):Dot(LookVector) / Direction:Dot(
                    LookVector
                ))
            end

            local v15 = v11 - arg12

            return v15.Unit, v15.Magnitude
        end

        v11 = RaycastParams.new()
        local t_5 = {}
        t_5[1] = {
            LocalPlayer.Character,
            unpack(require(game.ReplicatedStorage.MainModule).Ignored)
        }
        v11.FilterDescendantsInstances = t_5
        v11.FilterType = Enum.RaycastFilterType.Exclude
        v11.IgnoreWater = true
        local Position = CurrentCamera.CFrame.Position
        local v16 = CurrentCamera.CFrame.LookVector * (arg13 or 200)
        local raycastResult = workspace:Raycast(Position, v16, v11)
        local v18 = (raycastResult and raycastResult.Position or Position + v16) - arg12

        return v18.Unit, v18.Magnitude
    end
}
local t_7 = {}

function t_4.shoot(arg14) -- line: 234
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] Players (copy)
    --  [3] u78 (copy)
    --  [4] t_4 (copy)
    --  [5] SkinAssets (copy)
    --  [6] u80 (copy)
    --  [7] u23 (copy)
    --  [8] TweenService (copy)
    --  [9] serverTimestamp (copy)
    --  [10] u25 (copy)
    --  [11] t_7 (copy)
    --  [12] t_1 (copy)
    --  [13] GunSoundPlay_m (copy)

    local R30
    local Shooter = arg14.Shooter
    local Handle = arg14.Handle
    local AimPosition = arg14.AimPosition
    local BeamColor = arg14.BeamColor
    local Hit = arg14.Hit
    local v19 = nil
    local IsReflecting = arg14.isReflecting
    local v20 = if workspace:GetAttribute("PrivateServer") ~= true then false else true
    local v21 = if LocalPlayer:GetAttribute("V3") ~= true then false else true
    local v22 = if LocalPlayer:GetAttribute("PrivateServerBypass") ~= true then false else true
    local v23 = if LocalPlayer:GetAttribute("StaffPanelDisable") ~= true then false else true
    local v24 = v21 and (if not v20 then not v23 else v22 and not v23)

    if Handle and Handle.Parent then
        v19 = if LocalPlayer:GetAttribute("InfiniteRange") and v24 then 999999999999999 else Handle.Parent:GetAttribute(
            "Range"
        )
    end

    local v25 = nil

    if Handle then
        v25 = Handle:GetAttribute("SkinName")
    end

    v23 = Players:GetPlayerFromCharacter(Shooter)
    v22 = Handle

    if v22 then
        v22 = u78(v23, Handle.Parent.Name)
    end

    v25 = if not Handle then v25 else if not Handle.Parent then v25 else if Handle.Parent.Name ~= "ONI" then v25 else "Kitty"
    local IsLeftHand = arg14.IsLeftHand
    local v27, v28 = t_4.getAim(Handle.Position, v19)

    if LocalPlayer:GetAttribute("InfiniteRange") and v24 then
        v28 = v19
    end

    if Shooter ~= LocalPlayer.Character then
        v28 = v19
    end

    v27 = arg14.ForcedOrigin or Handle.Muzzle.WorldPosition
    v21 = (AimPosition - v27).Unit
    v20 = RaycastParams.new()
    local v29 = {}
    local v30 = { Shooter, unpack(require(game.ReplicatedStorage.MainModule).Ignored) }
    v29[1] = v30
    v20.FilterDescendantsInstances = v29
    v30 = Enum.RaycastFilterType.Exclude
    v20.FilterType = v30
    v30 = true
    v20.IgnoreWater = v30
    local raycastResult_1 = workspace:Raycast(v27, v21 * v19, v20)
    local v32, v33

    if raycastResult_1 then
        v30 = raycastResult_1.Instance
        v32 = raycastResult_1.Position
        v33 = raycastResult_1.Normal
    else
        v32 = if LocalPlayer:GetAttribute("InfiniteRange") and v24 then v27 + v21 * v19 else v27 + v21 * math.min(
            v28,
            v19
        )
        v33 = nil
        v30 = nil
    end

    local BULLETRAYS_Part = Instance.new("Part")
    BULLETRAYS_Part:SetAttribute("OwnerCharacter", Shooter.Name)
    BULLETRAYS_Part.Name = "BULLET_RAYS"
    BULLETRAYS_Part.Anchored = true
    BULLETRAYS_Part.CanCollide = false
    BULLETRAYS_Part.Size = Vector3.new(0, 0, 0)
    BULLETRAYS_Part.Transparency = 1
    game.Debris:AddItem(BULLETRAYS_Part, 0.5)
    BULLETRAYS_Part.CFrame = CFrame.new(v27, v32)
    BULLETRAYS_Part.Material = Enum.Material.SmoothPlastic
    BULLETRAYS_Part.Parent = workspace.Ignored.Siren.Radius
    v28 = Instance.new("Attachment")
    v28.Position = Vector3.new(0, 0, 0)
    v28.Parent = BULLETRAYS_Part
    v24 = Instance.new("Attachment")
    v24.Position = Vector3.new(0, 0, -(v32 - v27).magnitude)
    v24.Parent = BULLETRAYS_Part
    local v34 = false
    local v35 = nil
    local v46

    if Handle then
        local v36 = Handle.Parent

        if v36 then
            v36 = Handle.Parent.Name
        end

        if
            v36
            and (if not v25 then SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v36) else v25 ~= "" or SkinAssets.GunSkinMuzzleParticle:FindFirstChild(
                v36
            ))
        then
            v25 = v25 ~= "" and v25 or v36
            v20 = if not IsLeftHand then "Muzzle" else "LeftMuzzle"

            if SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v25) then
                if not IsReflecting then
                    local v38

                    if SkinAssets.GunSkinMuzzleParticle[v25]:FindFirstChild(v20) or IsLeftHand then
                        v29 = Handle.Parent:FindFirstChild("Default") and Handle.Parent.Default:FindFirstChild(
                            "Mesh"
                        ) and Handle.Parent.Default.Mesh:FindFirstChild(v20) or Handle:FindFirstChild(
                            v20
                        )
                        local v37

                        if IsLeftHand then
                            v37 = Handle.Parent:FindFirstChild("Default") and Handle.Parent.Default:FindFirstChild(
                                "Mesh"
                            ) and Handle.Parent.Default.Mesh.DualWieldLeftHandMesh:FindFirstChild(
                                v20
                            ) or v29
                            v38 = if v37 == v29 then false else true

                            if v38 then
                                v29 = v37
                            end
                        else
                            v38 = false
                        end

                        if v29 then
                            v37 = if v38 then v29 else if SkinAssets.GunSkinMuzzleParticle[v25].Muzzle:FindFirstChild(
                                "Different_GunMuzzle"
                            ) then SkinAssets.GunSkinMuzzleParticle[v25][v20].Different_GunMuzzle[v36] else SkinAssets.GunSkinMuzzleParticle[v25][v20]

                            for _, child in v37:GetChildren() do
                                local v39 = child:GetAttribute("EmitCount")

                                if IsLeftHand then
                                    if child then
                                        v39 = child or child:Clone()
                                    else
                                        v39 = child:Clone()
                                    end
                                else
                                    v39 = child:Clone()
                                end

                                if v22 then
                                    u80(v39, v22)
                                end

                                v39.Parent = v29
                                v39:Emit(R30)

                                if not v38 then
                                    task.delay(v39.Lifetime.Max, function() -- line: 407
                                        -- upvalues:
                                        --  [1] v39 (copy)

                                        v39:Destroy()
                                    end)
                                end
                            end
                        end
                    else
                        v38 = SkinAssets.GunSkinMuzzleParticle[v25]:GetChildren()
                        local v43 = v38[math.random(#v38)]:Clone()

                        if v22 then
                            u80(v43, v22)
                        end

                        v43.Parent = v28
                        v43:Emit(v43.Rate)
                    end
                end

                v34 = true
            end

            if SkinAssets.GunBeam:FindFirstChild(v25) then
                v20 = SkinAssets.GunBeam[v25]
                local v44 = if not IsLeftHand then "GunBeam" else "LeftGunBeam"
                local v45 = v20:FindFirstChild(v44) or v20.GunBeam

                if IsLeftHand and v45:IsA("BasePart") then
                    v45:FindFirstChild("LeftHandBeam")
                end

                if v45:IsA("BasePart") then
                    v46 = { Parent = nil, Attachment0 = nil, Attachment1 = nil }
                    local DifferentGunBeam = v45:FindFirstChild("Different_GunBeam")

                    if DifferentGunBeam and DifferentGunBeam:FindFirstChild(v36) then
                        local v47 = DifferentGunBeam[v36][v44]

                        if v47 and v47:IsA("BasePart") then
                            v35 = v47:Clone()
                        elseif v47 then
                            v46 = v47:Clone() or v46
                        end
                    else
                        v35 = v45:Clone()
                    end
                else
                    v46 = v45:Clone()
                end
            else
                v46 = game.ReplicatedStorage.GunBeam:Clone()
                v46.Color = BeamColor and ColorSequence.new(BeamColor) or v46.Color
            end
        else
            v46 = game.ReplicatedStorage.GunBeam:Clone()
            v46.Color = BeamColor and ColorSequence.new(BeamColor) or v46.Color
        end
    else
        v46 = nil
    end

    if v22 then
        if v46 and typeof(v46) == "Instance" then
            u80(v46, v22)
        end

        if v35 and typeof(v35) == "Instance" then
            u80(v35, v22)
        end
    end

    task.spawn(function() -- line: 477
        -- upvalues:
        --  [1] v35 (ref)
        --  [2] v32 (ref)
        --  [3] v27 (copy)
        --  [4] u23 (ref)
        --  [5] v30 (ref)
        --  [6] v33 (ref)
        --  [7] v22 (copy)
        --  [8] u80 (ref)
        --  [9] v25 (ref)
        --  [10] SkinAssets (ref)
        --  [11] BULLETRAYS_Part (copy)
        --  [12] Handle (ref)
        --  [13] v34 (ref)
        --  [14] TweenService (ref)

        local v69

        if v35 then
            local Magnitude = (v32 - v27).magnitude
            local v51 = Magnitude / 725
            v35.Anchored = true
            v35.CanCollide = false
            v35.CanQuery = false
            v35.CFrame = CFrame.new(v27, v32)
            local v54 = v35.CFrame * CFrame.new(0, 0, -Magnitude)
            v35.Parent = workspace.Ignored.Siren.Radius
            task.delay(v51 + 5, function() -- line: 502
                -- upvalues:
                --  [1] v35 (ref)

                v35:Destroy()
                v35 = nil
            end)

            if v35:GetAttribute("SpecialEffects") then
                for _, val in pairs(v35:GetDescendants()) do
                    if val:IsA("Trail") and val:GetAttribute("ColorRandom") then
                        local ColorRandom_1 = val:GetAttribute("ColorRandom")
                        val.Color = ColorSequence.new(u23(ColorRandom_1, math.random()))
                    end
                end
            end

            local v58 = game:GetService("TweenService")
            local v59 = v35
            local tweenInfo_1 = TweenInfo.new(0.05, Enum.EasingStyle.Linear)
            local t_9 = {}
            t_9.CFrame = v35.CFrame * CFrame.new(0, 0, -0.1)
            v58 = v58:Create(v59, tweenInfo_1, t_9)
            v58:Play()
            task.wait(0.05)

            if v58.PlaybackState ~= Enum.PlaybackState.Completed then
                v58:Pause()
            end

            v58 = nil

            if if not _G.Reduce_Lag then v35:GetAttribute("LOWGFX") else not v35:GetAttribute(
                "NoSlow"
            ) or v35:GetAttribute("LOWGFX") then
                v35.CFrame = v54
            else
                v58 = game:GetService("TweenService"):Create(
                    v35,
                    TweenInfo.new(v51, Enum.EasingStyle.Linear),
                    { CFrame = v54 }
                )
                v58:Play()
                task.wait(v51)
            end

            local v62 = nil

            if v30 then
                v62 = v30:FindFirstChildOfClass("Humanoid")

                if not v62 then
                    local Model = v30:FindFirstAncestorWhichIsA("Model")
                    local v63 = Model

                    if v63 then
                        v63 = Model:FindFirstChildOfClass("Humanoid")
                    end

                    v62 = v63
                end
            end

            if
                v35:FindFirstChild("Impact")
                and v30
                and v30.Parent
                and v33
                and (not v62 or not v62:IsDescendantOf(workspace.Players))
            then
                if v22 then
                    u80(v35.Impact, v22)
                end

                if v58 and v58.PlaybackState ~= Enum.PlaybackState.Completed then
                    task.wait(0.05)
                end

                if not v35:FindFirstChild("NoNormal") then
                    v35.CFrame = CFrame.new(v32, v32 - v33)
                end

                for _, val_1 in pairs(v35.Impact:GetChildren()) do
                    if val_1:IsA("ParticleEmitter") then
                        val_1:Emit(val_1:GetAttribute("EmitCount") or 1)
                    end
                end
            else
                for _, val_2 in pairs(v35:GetChildren()) do
                    if val_2:IsA("BasePart") then
                        val_2.Transparency = 1
                    end
                end
            end

            if v35 then
                for _, val_3 in pairs(v35:GetDescendants()) do
                    if val_3:IsA("ParticleEmitter") then
                        val_3.Enabled = false
                    end
                end
            end
        else
            local GunBeam = SkinAssets.GunBeam

            if
                v30
                and v30:IsDescendantOf(workspace.MAP)
                and v25
                and SkinAssets.GunBeam:FindFirstChild(v25)
                and GunBeam[v25]:FindFirstChild("Impact")
            then
                v69 = nil

                if v30 then
                    v69 = v30:FindFirstChildOfClass("Humanoid")

                    if not v69 then
                        local Model_1 = v30:FindFirstAncestorWhichIsA("Model")
                        local v73 = Model_1

                        if v73 then
                            v73 = Model_1:FindFirstChildOfClass("Humanoid")
                        end

                        v69 = v73
                    end
                end

                local isDescendant = v69:IsDescendantOf(workspace.Players)

                if not v69 or not isDescendant then
                    local v74 = SkinAssets.GunBeam[v25].Impact:Clone()

                    if v22 then
                        u80(v74, v22)
                    end

                    v74.Parent = workspace.Ignored
                    v74:PivotTo(
                        CFrame.new(v32, v32 + v33 * 5) * CFrame.Angles(-1.5707963267948966, 0, 0)
                    )

                    for _, val_4 in pairs(v74:GetDescendants()) do
                        if val_4:IsA("ParticleEmitter") then
                            val_4:Emit(val_4:GetAttribute("EmitCount") or 1)
                        end
                    end

                    task.delay(1.5, function() -- line: 601
                        -- upvalues:
                        --  [1] v74 (ref)

                        v74:Destroy()
                        v74 = nil
                    end)
                end
            end
        end

        v69 = Instance.new("PointLight")
        v69.Brightness = 0.5
        v69.Range = 15
        v69.Shadows = true
        local New_1 = Color3.new(1, 1, 1)
        v69.Color = New_1
        v69.Parent = BULLETRAYS_Part
        local ShootBBGUI = Handle:FindFirstChild("ShootBBGUI")
        local v83 = ShootBBGUI

        if v83 then
            v83 = not v34

            if v83 then
                v83 = ShootBBGUI:FindFirstChild("Shoot")
            end
        end

        if v83 then
            v83.Size = UDim2.new(0, 0, 0, 0)
            v83.ImageTransparency = 1
            v83.Visible = true
            TweenService:Create(
                v83,
                TweenInfo.new(
                    0.4,
                    Enum.EasingStyle.Bounce,
                    Enum.EasingDirection.In,
                    0,
                    false,
                    0
                ),
                { Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 0.4 }
            ):Play()
            TweenService:Create(
                v69,
                TweenInfo.new(
                    0.4,
                    Enum.EasingStyle.Bounce,
                    Enum.EasingDirection.In,
                    0,
                    false,
                    0
                ),
                { Range = 0 }
            ):Play()
            wait(0.4)
            BULLETRAYS_Part:Destroy()
            TweenService:Create(
                v83,
                TweenInfo.new(
                    0.2,
                    Enum.EasingStyle.Bounce,
                    Enum.EasingDirection.In,
                    0,
                    false,
                    0
                ),
                { Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 1 }
            ):Play()
            wait(0.2)
            v83.Visible = false
        end
    end)
    v46.Attachment0 = v28
    v46.Attachment1 = v24
    v46.Name = "NewGunBeam"
    v46.Parent = BULLETRAYS_Part

    if Shooter == LocalPlayer.Character and workspace:GetServerTimeNow() - serverTimestamp > 0.95 then
        u25(Handle)
    end

    if not t_7[Handle] then
        local v87 = v25 or "None"
        v46 = Handle.Parent.Name
        v24 = if t_1[v87] == "All" then false else not t_1[v87] or (if t_1[v87][v46] then false else true)
        task.spawn(GunSoundPlay_m.SoundPlay, Handle, v24)
        t_7[Handle] = true
        task.delay(0.021, function() -- line: 653
            -- upvalues:
            --  [1] t_7 (ref)
            --  [2] Handle (ref)

            t_7[Handle] = nil
        end)
    end

    task.spawn(function() -- line: 662
        -- upvalues:
        --  [1] Handle (ref)
        --  [2] IsLeftHand (copy)
        --  [3] t_4 (ref)
        --  [4] Shooter (copy)
        --  [5] v32 (ref)
        --  [6] BeamColor (copy)
        --  [7] Hit (copy)
        --  [8] v19 (ref)

        if Handle:GetAttribute("DualWield") and not IsLeftHand then
            t_4.shoot(
                {
                    Shooter = Shooter,
                    Handle = Handle,
                    ForcedOrigin = Handle.Parent.Default.Mesh.DualWieldLeftHandMesh.LeftMuzzle.WorldPosition,
                    AimPosition = v32,
                    BeamColor = BeamColor,
                    Hit = Hit,
                    Range = v19,
                    IsLeftHand = true
                }
            )
        end
    end)

    return v32, v30, v33
end

return t_4
