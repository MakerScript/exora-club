-- Script Path: game:GetService("ReplicatedStorage").Modules.GunHandler
-- Took 0.04s to decompile.
-- Executor: Madium (2.0.0)

local t = { "[TacticalShotgun]" }
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local CurrentCamera = workspace.CurrentCamera
local TweenService = game:GetService("TweenService")
game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local mouse = LocalPlayer:GetMouse()
local v1 = LocalPlayer.Character
local SkinAssets = ReplicatedStorage.SkinAssets

if not v1 then
    v1 = LocalPlayer.CharacterAdded:Wait()
end

local animationTrack = v1.Humanoid.Animator:LoadAnimation(
    ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("Shoot")
)
local animationTrack_1 = v1.Humanoid.Animator:LoadAnimation(
    ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("AimShoot")
)
local serverTimestamp = workspace:GetServerTimeNow()
local GunSoundPlay_m = require(ReplicatedStorage:WaitForChild("GunSoundPlay"))

local function InterpolateColor(arg1, arg2) -- line: 19
    if arg2 == 0 then
        return arg1.Keypoints[1].Value
    end

    if arg2 == 1 then
        return arg1.Keypoints[#arg1.Keypoints].Value
    end

    for index = 1, #arg1.Keypoints - 1 do
        local v3 = arg1.Keypoints[index]
        local v4 = arg1.Keypoints[index + 1]

        if arg2 >= v3.Time and arg2 < v4.Time then
            local v5 = (arg2 - v3.Time) / (v4.Time - v3.Time)

            return Color3.new(
                (v4.Value.R - v3.Value.R) * v5 + v3.Value.R,
                (v4.Value.G - v3.Value.G) * v5 + v3.Value.G,
                (v4.Value.B - v3.Value.B) * v5 + v3.Value.B
            )
        end
    end
end

local function PlayShootAnimation(arg3) -- line: 40
    -- upvalues:
    --  [1] v1 (copy)
    --  [2] LocalPlayer (copy)
    --  [3] animationTrack (ref)
    --  [4] ReplicatedStorage (copy)
    --  [5] animationTrack_1 (ref)
    --  [6] t (copy)

    if v1 ~= LocalPlayer.Character then
        animationTrack = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage.Animations.GunCombat.Shoot
        )
        animationTrack_1 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage.Animations.GunCombat.AimShoot
        )
    end

    if _G.Aimed or table.find(t, arg3.Parent.Name) then
        animationTrack_1:Play()

        return
    end

    animationTrack:Play()
end

shared.PlayerShot = PlayShootAnimation
local t_1 = {
    GetCanShoot = require(script.CanShoot),
    GetAim = function(arg4) --[[ GetAim ]] -- line: 56
        -- upvalues:
        --  [1] CurrentCamera (copy)
        --  [2] mouse (copy)

        if _G.MobileShiftLock then
            return (CurrentCamera.CFrame.p + CurrentCamera.CFrame.LookVector * 60 - arg4).unit
        end

        local v6

        if mouse.Target then
            v6 = mouse.Hit.p
        else
            local v7 = CurrentCamera.CFrame
            local LookVector = v7.LookVector
            local P = v7.p
            local ray = CurrentCamera:ScreenPointToRay(mouse.X, mouse.Y)
            local Direction = ray.Direction
            local Origin = ray.Origin
            v6 = Origin + Direction * ((P + LookVector * 60 - Origin):Dot(LookVector) / Direction:Dot(
                LookVector
            ))
        end

        return (v6 - arg4).Unit, (v6 - arg4).Magnitude
    end
}
local t_2 = {}

function t_1.Shoot(arg5) -- line: 78
    -- upvalues:
    --  [1] t_1 (copy)
    --  [2] ReplicatedStorage (copy)
    --  [3] SkinAssets (copy)
    --  [4] InterpolateColor (copy)
    --  [5] TweenService (copy)
    --  [6] LocalPlayer (copy)
    --  [7] serverTimestamp (copy)
    --  [8] PlayShootAnimation (copy)
    --  [9] t_2 (copy)
    --  [10] GunSoundPlay_m (copy)

    local Shooter = arg5.Shooter
    local Handle = arg5.Handle
    local AimPosition = arg5.AimPosition
    local BeamColor = arg5.BeamColor
    local Hit = arg5.Hit
    local v9 = arg5.Range or 200
    local v10 = nil
    local IsReflecting = arg5.IsReflecting

    if Handle then
        v10 = Handle:GetAttribute("SkinName")
    end

    local v11, v12 = t_1.GetAim(Handle.Position)
    v12 = v12 or v9
    v11 = arg5.ForcedOrigin or Handle.Muzzle.WorldPosition
    local Unit = (AimPosition - v11).Unit
    local v13 = RaycastParams.new()
    v13.FilterDescendantsInstances = {
        Shooter,
        unpack(require(ReplicatedStorage.MainModule).Ignored)
    }
    v13.FilterType = Enum.RaycastFilterType.Exclude
    v13.IgnoreWater = true
    local v14, v15, v16

    if Hit then
        v14 = arg5.Hit
        v15 = arg5.AimPosition
        v16 = arg5.Normal
    else
        local raycastResult = workspace:Raycast(v11, Unit * v9, v13)

        if raycastResult then
            v14 = raycastResult.Instance
            v15 = raycastResult.Position
            v16 = raycastResult.Normal
        else
            v15 = v11 + Unit * math.min(v12, v9)
            v14 = nil
            v16 = nil
        end
    end

    local BULLETRAYS_Part = Instance.new("Part")
    BULLETRAYS_Part:SetAttribute("OwnerCharacter", Shooter.Name)
    BULLETRAYS_Part.Name = "BULLET_RAYS"
    BULLETRAYS_Part.Anchored = true
    BULLETRAYS_Part.CanCollide = false
    BULLETRAYS_Part.Size = Vector3.new(0, 0, 0)
    BULLETRAYS_Part.Transparency = 1
    game.Debris:AddItem(BULLETRAYS_Part, 1)
    BULLETRAYS_Part.CFrame = CFrame.new(v11, v15)
    BULLETRAYS_Part.Material = Enum.Material.SmoothPlastic
    BULLETRAYS_Part.Parent = workspace.Ignored.Siren.Radius
    local Attachment = Instance.new("Attachment")
    Attachment.Position = Vector3.new(0, 0, 0)
    Attachment.Parent = BULLETRAYS_Part
    local Attachment_1 = Instance.new("Attachment")
    Attachment_1.Position = Vector3.new(0, 0, -(v15 - v11).magnitude)
    Attachment_1.Parent = BULLETRAYS_Part
    local v18 = false
    local v19 = nil
    local v26

    if Handle then
        local Name = Handle.Parent.Name

        if if not v10 then SkinAssets.GunSkinMuzzleParticle:FindFirstChild(Name) else v10 ~= "" or SkinAssets.GunSkinMuzzleParticle:FindFirstChild(
            Name
        ) then
            v10 = if v10 ~= "" then v10 or Name else Name or v10 or Name

            if SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v10) then
                if not IsReflecting then
                    if SkinAssets.GunSkinMuzzleParticle[v10]:FindFirstChild("Muzzle") then
                        v13 = Handle.Parent:FindFirstChild("Default") and Handle.Parent.Default:FindFirstChild(
                            "Mesh"
                        ) and Handle.Parent.Default.Mesh:FindFirstChild("Muzzle") or Handle:FindFirstChild(
                            "Muzzle"
                        )

                        if v13 then
                            for _, val in pairs(
                                (if SkinAssets.GunSkinMuzzleParticle[v10].Muzzle:FindFirstChild(
                                    "Different_GunMuzzle"
                                ) then SkinAssets.GunSkinMuzzleParticle[v10].Muzzle.Different_GunMuzzle[Name] else SkinAssets.GunSkinMuzzleParticle[v10].Muzzle):GetChildren()
                            ) do
                                local v23 = val:GetAttribute("EmitCount") or 1
                                local v24 = val:Clone()
                                v24.Parent = v13
                                v24:Emit(v23)
                                task.delay(v24.Lifetime.Max, function() -- line: 166
                                    -- upvalues:
                                    --  [1] v24 (copy)

                                    v24:Destroy()
                                end)
                            end
                        end
                    else
                        local children = SkinAssets.GunSkinMuzzleParticle[v10]:GetChildren()
                        local v25 = children[math.random(#children)]:Clone()
                        v25.Parent = Attachment
                        v25:Emit(v25.Rate)
                    end
                end

                v18 = true
            end

            if SkinAssets.GunBeam:FindFirstChild(v10) then
                if SkinAssets.GunBeam[v10].GunBeam:IsA("BasePart") then
                    v26 = { Parent = nil, Attachment0 = nil, Attachment1 = nil }

                    if SkinAssets.GunBeam[v10].GunBeam:FindFirstChild("Different_GunBeam") then
                        if SkinAssets.GunBeam[v10].GunBeam.Different_GunBeam[Name].GunBeam:IsA(
                            "BasePart"
                        ) then
                            v19 = SkinAssets.GunBeam[v10].GunBeam.Different_GunBeam[Name].GunBeam:Clone()
                        else
                            v26 = SkinAssets.GunBeam[v10].GunBeam.Different_GunBeam[Name].GunBeam:Clone()
                        end
                    else
                        v19 = SkinAssets.GunBeam[v10].GunBeam:Clone()
                    end
                else
                    v26 = SkinAssets.GunBeam[v10].GunBeam:Clone()
                end
            else
                v26 = ReplicatedStorage.GunBeam:Clone()
                v26.Color = BeamColor and ColorSequence.new(BeamColor) or v26.Color
            end
        else
            v26 = ReplicatedStorage.GunBeam:Clone()
            v26.Color = BeamColor and ColorSequence.new(BeamColor) or v26.Color
        end
    else
        v26 = nil
    end

    task.spawn(function() -- line: 211
        -- upvalues:
        --  [1] v19 (ref)
        --  [2] v15 (ref)
        --  [3] v11 (copy)
        --  [4] InterpolateColor (ref)
        --  [5] TweenService (ref)
        --  [6] v14 (ref)
        --  [7] v16 (ref)
        --  [8] v10 (ref)
        --  [9] SkinAssets (ref)
        --  [10] BULLETRAYS_Part (copy)
        --  [11] Handle (copy)
        --  [12] v18 (ref)

        if v19 then
            local Magnitude = (v15 - v11).magnitude
            local v30 = Magnitude / 725
            v19.Anchored = true
            v19.CanCollide = false
            v19.CanQuery = false
            v19.CFrame = CFrame.new(v11, v15)
            local v33 = v19.CFrame * CFrame.new(0, 0, -Magnitude)
            v19.Parent = workspace.Ignored.Siren.Radius
            task.delay(v30 + 5, function() -- line: 221
                -- upvalues:
                --  [1] v19 (ref)

                v19:Destroy()
                v19 = nil
            end)

            if v19:GetAttribute("SpecialEffects") then
                for _, val_1 in pairs(v19:GetDescendants()) do
                    if val_1:IsA("Trail") and val_1:GetAttribute("ColorRandom") then
                        local ColorRandom = val_1:GetAttribute("ColorRandom")
                        val_1.Color = ColorRandom.new(InterpolateColor(ColorRandom, math.random()))
                    end
                end
            end

            local v36 = TweenService
            local v37 = v19
            local tweenInfo = TweenInfo.new(0.05, Enum.EasingStyle.Linear)
            local v39 = v36:Create(v37, tweenInfo, { CFrame = v19.CFrame * CFrame.new(0, 0, -0.1) })
            v39:Play()
            task.wait(0.05)

            if v39.PlaybackState ~= Enum.PlaybackState.Completed then
                v39:Pause()
            end

            local v40 = nil

            if if not _G.Reduce_Lag then v19:GetAttribute("LOWGFX") else not v19:GetAttribute(
                "NoSlow"
            ) or v19:GetAttribute("LOWGFX") then
                v19.CFrame = v33
            else
                v40 = TweenService:Create(
                    v19,
                    TweenInfo.new(v30, Enum.EasingStyle.Linear),
                    { CFrame = v33 }
                )
                v40:Play()
                task.wait(v30)
            end

            if
                v19:FindFirstChild("Impact")
                and v14
                and v16
                and v14.Parent
                and not v14.Parent:FindFirstChild("Humanoid")
            then
                if v40 and v40.PlaybackState ~= Enum.PlaybackState.Completed then
                    task.wait(0.05)
                end

                if not v19:FindFirstChild("NoNormal") then
                    v19.CFrame = CFrame.new(v15, v15 - v16)
                end

                for _, val_2 in pairs(v19.Impact:GetChildren()) do
                    if val_2:IsA("ParticleEmitter") then
                        val_2:Emit(val_2:GetAttribute("EmitCount") or 1)
                    end
                end
            else
                for _, val_3 in pairs(v19:GetChildren()) do
                    if val_3:IsA("BasePart") then
                        val_3.Transparency = 1
                    end
                end
            end

            if v19 then
                for _, val_4 in pairs(v19:GetDescendants()) do
                    if val_4:IsA("ParticleEmitter") then
                        val_4.Enabled = false
                    end
                end
            end
        else
            local v47 = v14
            local isDescendant = v14:IsDescendantOf(workspace.MAP)
            local v49 = v10

            if
                v47
                and isDescendant
                and v49
                and SkinAssets.GunBeam:FindFirstChild(v10)
                and SkinAssets.GunBeam[v10]:FindFirstChild("Impact")
            then
                local v52 = SkinAssets.GunBeam[v10].Impact:Clone()
                v52.Parent = workspace.Ignored
                v52:PivotTo(
                    CFrame.new(v15, v15 + v16 * 5) * CFrame.Angles(-1.5707963267948966, 0, 0)
                )

                for _, val_5 in pairs(v52:GetDescendants()) do
                    if val_5:IsA("ParticleEmitter") then
                        val_5:Emit(val_5:GetAttribute("EmitCount") or 1)
                    end
                end

                task.delay(1.5, function() -- line: 290
                    -- upvalues:
                    --  [1] v52 (ref)

                    v52:Destroy()
                    v52 = nil
                end)
            end
        end

        local New_1 = Instance.new("PointLight")
        New_1.Brightness = 0
        New_1.Range = 0
        New_1.Enabled = false
        New_1.Parent = BULLETRAYS_Part
        local ShootBBGUI = Handle:FindFirstChild("ShootBBGUI")
        local v55 = ShootBBGUI

        if v55 then
            v55 = not v18

            if v55 then
                v55 = ShootBBGUI:FindFirstChild("Shoot")
            end
        end

        if v55 then
            v55.Size = UDim2.new(0, 0, 0, 0)
            v55.ImageTransparency = 1
            v55.Visible = true
            TweenService:Create(
                v55,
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
                New_1,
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
                v55,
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
            v55.Visible = false
        end
    end)
    v26.Attachment0 = Attachment
    v26.Attachment1 = Attachment_1
    v26.Name = "NewGunBeam"
    v26.Parent = BULLETRAYS_Part

    if Shooter == LocalPlayer.Character and workspace:GetServerTimeNow() - serverTimestamp > 0.95 then
        PlayShootAnimation(Handle)
    end

    if not t_2[Handle] then
        task.spawn(GunSoundPlay_m.SoundPlay, Handle, true)
        t_2[Handle] = true
        task.delay(0.021, function() -- line: 338
            -- upvalues:
            --  [1] t_2 (ref)
            --  [2] Handle (copy)

            t_2[Handle] = nil
        end)
    end

    if game.Lighting:GetAttribute("printhits") then
        local v59 = v14
        local g_print = print

        if v59 then
            v59 = v14:GetFullName()
        end

        g_print(v59)
    end

    return v15, v14, v16
end

return t_1
