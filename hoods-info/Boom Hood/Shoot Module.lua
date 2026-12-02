-- Script Path: game:GetService("ReplicatedStorage").Modules.GunModule
-- Took 0.06s to decompile.
-- Executor: Madium (2.0.0)

local CurrentCamera = workspace.CurrentCamera
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local mouse = LocalPlayer:GetMouse()
local serverTimestamp = workspace:GetServerTimeNow()
local Muzzles = ReplicatedStorage:WaitForChild("Muzzles")
local SkinAssets = ReplicatedStorage:WaitForChild("SkinAssets")
local v1 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local animationTrack = v1:WaitForChild("Humanoid").Animator:LoadAnimation(
    ReplicatedStorage:WaitForChild("ClientAnimations"):WaitForChild("SmallGunShot")
)
local animationTrack_1 = v1.Humanoid.Animator:LoadAnimation(
    ReplicatedStorage:WaitForChild("ClientAnimations"):WaitForChild("SmallGunAimShot")
)
local Inventory_m = require(ReplicatedStorage.Inventory)
local GunSoundPlay_m = require(script.GunSoundPlay)
local BulletColors_m = require(script.BulletColors)
local Config_m = require(script:WaitForChild("Config"))
local t = { "[Shotgun]", "[TacticalShotgun]", "[Double-Barrel SG]", "[Flintlock]" }

local function EvalColorSequence(arg1, arg2) -- line: 40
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

local function PlayerShot(arg3) -- line: 61
    -- upvalues:
    --  [1] v1 (copy)
    --  [2] LocalPlayer (copy)
    --  [3] animationTrack (ref)
    --  [4] ReplicatedStorage (copy)
    --  [5] animationTrack_1 (ref)
    --  [6] t (copy)

    if v1 ~= LocalPlayer.Character then
        animationTrack = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage:WaitForChild("ClientAnimations"):WaitForChild("SmallGunShot")
        )
        animationTrack_1 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage:WaitForChild("ClientAnimations"):WaitForChild("SmallGunAimShot")
        )
    end

    if _G.Aimed or _G.MobleAimingIn or table.find(t, arg3.Parent.Name) then
        animationTrack_1:Play()

        return
    end

    animationTrack:Play()
end

local t_1 = {}
shared.playerShot = PlayerShot
local t_2 = {
    getCanShoot = require(script.CanShoot),
    getAim = function(arg4, arg5) --[[ getAim ]] -- line: 79
        -- upvalues:
        --  [1] LocalPlayer (copy)
        --  [2] CurrentCamera (copy)
        --  [3] mouse (copy)

        if _G.MobileShiftLock or _G.MobleAimingIn then
            local raycastParams = RaycastParams.new()
            raycastParams.FilterDescendantsInstances = {
                LocalPlayer.Character,
                unpack(require(game.ReplicatedStorage.MainModule).Ignored)
            }
            raycastParams.FilterType = Enum.RaycastFilterType.Exclude
            raycastParams.IgnoreWater = true
            local Position = CurrentCamera.CFrame.Position
            local v6 = (CurrentCamera.CFrame.LookVector + Vector3.new(0, -0.035, 0)).Unit * (arg5 or 200)
            local raycastResult = workspace:Raycast(Position, v6, raycastParams)
            local v8 = (raycastResult and raycastResult.Position or Position + v6) - arg4

            return v8.Unit, v8.Magnitude
        end

        local v9

        if mouse.Target then
            v9 = mouse.Hit.p
        else
            local v10 = CurrentCamera.CFrame.p + CurrentCamera.CFrame.LookVector * (arg5 or 200)
            local LookVector = CurrentCamera.CFrame.LookVector
            local ray = CurrentCamera:ScreenPointToRay(mouse.X, mouse.Y)
            local Direction = ray.Direction
            local Origin = ray.Origin
            v9 = Origin + Direction * ((v10 - Origin):Dot(LookVector) / Direction:Dot(LookVector))
        end

        local v12 = v9 - arg4

        return v12.Unit, v12.Magnitude
    end
}

local function IsBulletPermeable(arg6) -- line: 111
    -- upvalues:
    --  [1] CollectionService (copy)

    if arg6:IsA("Terrain") then
        return false
    end

    if arg6:GetAttribute("BulletPass") or CollectionService:HasTag(arg6, "BulletPass") then
        return true
    end

    local v13 = false
    local Parent = arg6.Parent
    local v15 = 0

    while Parent do
        if Parent == workspace or not (v15 < 8) then
            break
        end

        if Parent:FindFirstChildOfClass("Humanoid") then
            return false
        end

        local v16 = Parent.Name:lower()

        if
            Parent:GetAttribute("BulletPass")
            or v16:find("fence", 1, true) and not v16:find("wooden", 1, true)
        then
            v13 = true
        end

        Parent = Parent.Parent
        v15 += 1
    end

    return v13
end

function t_2.shoot(arg7) -- line: 135
    -- upvalues:
    --  [1] t_2 (copy)
    --  [2] SkinAssets (copy)
    --  [3] Inventory_m (copy)
    --  [4] LocalPlayer (copy)
    --  [5] Config_m (copy)
    --  [6] IsBulletPermeable (copy)
    --  [7] Muzzles (copy)
    --  [8] BulletColors_m (copy)
    --  [9] EvalColorSequence (copy)
    --  [10] TweenService (copy)
    --  [11] serverTimestamp (copy)
    --  [12] PlayerShot (copy)
    --  [13] t_1 (copy)
    --  [14] GunSoundPlay_m (copy)

    local Shooter = arg7.Shooter
    local Handle = arg7.Handle
    local AimPosition = arg7.AimPosition
    local BeamColor = arg7.BeamColor
    local IsReflecting = arg7.IsReflecting
    local v17 = arg7.Hit
    local BulletType = arg7.BulletType
    local BulletEffect = arg7.BulletEffect
    local v18 = arg7.Range or 200
    local v19 = Handle

    if v19 then
        v19 = Handle:GetAttribute("SkinName")
    end

    local v20 = Handle and Handle.Parent and Handle.Parent.Name
    local v21, v22 = t_2.getAim(Handle.Position, v18)

    if
        v19
        and v19 ~= ""
        and not SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v19)
        and not SkinAssets.GunBeam:FindFirstChild(v19)
        and Inventory_m
        and Inventory_m[v20]
        and Inventory_m[v20][v19]
        and Inventory_m[v20][v19].DisplayName
        and (SkinAssets.GunSkinMuzzleParticle:FindFirstChild(Inventory_m[v20][v19].DisplayName) or SkinAssets.GunBeam:FindFirstChild(
            Inventory_m[v20][v19].DisplayName
        ))
    then
        v19 = Inventory_m[v20][v19].DisplayName
    end

    if Shooter ~= LocalPlayer.Character then
        v22 = v18
    end

    v21 = arg7.ForcedOrigin or Handle.Muzzle.WorldPosition
    local Unit = (AimPosition - v21).Unit
    local raycastParams_1 = RaycastParams.new()
    local v23

    if _G.Tracers == true then
        v23 = { Shooter, unpack(require(game.ReplicatedStorage.MainModule).Ignored) }
        raycastParams_1.FilterDescendantsInstances = v23
    else
        v23 = { workspace.Ignored, Handle.Parent, Shooter }
        raycastParams_1.FilterDescendantsInstances = v23
    end

    v23 = Enum.RaycastFilterType.Exclude
    raycastParams_1.FilterType = v23
    v23 = true
    raycastParams_1.IgnoreWater = v23
    local v24, v25, v26, v27, v28, v33

    if v17 then
        v23 = arg7.Hit
        v24 = arg7.AimPosition
        v25 = arg7.Normal
    else
        v26 = v20

        if v26 then
            v26 = Config_m[v20]
        end

        v27 = if not v26 then v20 == "[Revolver]" else if not v26.RandomBulletOffsets then v20 == "[Revolver]" else true
        v26 = if not v27 then 1 else 5.5
        v28 = if not v27 then 2 else 6.5
        local overlapParams = OverlapParams.new()
        overlapParams.FilterType = Enum.RaycastFilterType.Exclude
        overlapParams.FilterDescendantsInstances = raycastParams_1.FilterDescendantsInstances
        local FilterDescendantsInstances = raycastParams_1.FilterDescendantsInstances
        local v29 = 0

        for _, val in workspace:GetPartBoundsInRadius(v21, v26, overlapParams) do
            if v29 >= 16 then
                break
            end

            if val:IsA("BasePart") and not val:IsA("Terrain") and val.CanQuery then
                local Size = val.Size
                local v30 = val:FindFirstAncestorOfClass("Model")
                local v31 = false

                while v30 do
                    if v30:FindFirstChildOfClass("Humanoid") then
                        v31 = true
                        break
                    end

                    v30 = v30:FindFirstAncestorOfClass("Model")
                end

                v30 = not v31

                if v30 then
                    v30 = v28 >= math.min(Size.X, Size.Y, Size.Z) and true
                end

                if not v30 and v27 and not v31 and (val:IsA("WedgePart") or val:IsA(
                    "CornerWedgePart"
                )) then
                    local raycastParams_2 = RaycastParams.new()
                    raycastParams_2.FilterType = Enum.RaycastFilterType.Include
                    raycastParams_2.FilterDescendantsInstances = { val }
                    local raycastResult_1 = workspace:Raycast(
                        v21,
                        Unit * (v26 + v28 + 1),
                        raycastParams_2
                    )

                    if not raycastResult_1 then
                        v30 = true
                    else
                        v33 = v28 + 0.5
                        local raycastResult_2 = workspace:Raycast(
                            raycastResult_1.Position + Unit * v33,
                            -Unit * v33,
                            raycastParams_2
                        )
                        v30 = if raycastResult_2 ~= nil then v28 >= (raycastResult_2.Position - raycastResult_1.Position).Magnitude else false
                    end
                end

                if v30 then
                    table.insert(FilterDescendantsInstances, val)
                    v29 += 1
                end
            end
        end

        if v29 > 0 then
            raycastParams_1.FilterDescendantsInstances = FilterDescendantsInstances
        end

        v29 = workspace:Raycast(v21, Unit * v18, raycastParams_1)

        for _ = 1, 12 do
            if not v29 or not IsBulletPermeable(v29.Instance) then
                break
            end

            table.insert(FilterDescendantsInstances, v29.Instance)
            raycastParams_1.FilterDescendantsInstances = FilterDescendantsInstances
            v29 = workspace:Raycast(v21, Unit * v18, raycastParams_1)
        end

        if v29 then
            v23 = v29.Instance
            v24 = v29.Position
            v25 = v29.Normal
        else
            v23 = nil
            v24 = v21 + Unit * math.min(v22, v18)
            v25 = nil
        end
    end

    v26 = Instance.new
    v27 = "Part"
    v26 = v26(v27)
    local v37 = v26
    v26 = "BULLET_RAYS"
    v37.Name = v26
    v28 = "OwnerCharacter"
    v37:SetAttribute(v28, Shooter.Name)
    v26 = true
    v37.Anchored = v26
    v26 = false
    v37.CanCollide = v26
    v26 = false
    v37.CanQuery = v26
    v26 = Vector3.new(0, 0, 0)
    v37.Size = v26
    v26 = 1
    v37.Transparency = v26
    v26 = CFrame.new
    v27 = v21
    v28 = v24
    v26 = v26(v27, v28)
    v37.CFrame = v26
    v26 = Enum.Material.SmoothPlastic
    v37.Material = v26
    v26 = workspace.Ignored
    v37.Parent = v26
    v26 = _G.Tracers

    if v26 == true then
        v26 = game.Debris
        v28 = v37
        v26:AddItem(v28, 1.1)
    elseif BulletType == false then
        v26 = game.Debris
        v28 = v37
        v26:AddItem(v28, 1)
    else
        v26 = game.Debris
        v28 = v37
        v26:AddItem(v28, 0.45)
    end

    v26 = Instance.new
    v27 = "Attachment"
    v26 = v26(v27)
    v22 = v26
    v26 = Vector3.new(0, 0, 0)
    v22.Position = v26
    v22.Parent = v37
    v26 = Instance.new
    v27 = "Attachment"
    v26 = v26(v27)
    local v38 = v26
    v27 = 0
    v28 = 0
    v26 = Vector3.new(v27, v28, -(v24 - v21).Magnitude)
    v38.Position = v26
    v38.Parent = v37
    local v26 = nil
    v27 = false
    local v28 = nil

    if _G.Tracers == true then
        if Handle then
            if if not v19 then SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v20) else v19 ~= "" or SkinAssets.GunSkinMuzzleParticle:FindFirstChild(
                v20
            ) then
                v19 = if v19 == "" then v20 else v19 or v20

                if SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v19) then
                    if not IsReflecting then
                        if SkinAssets.GunSkinMuzzleParticle[v19]:FindFirstChild("Muzzle") then
                            v17 = Handle.Parent:FindFirstChild("Default") and Handle.Parent.Default:FindFirstChild(
                                "Mesh"
                            ) and Handle.Parent.Default.Mesh:FindFirstChild("Muzzle") or Handle:FindFirstChild(
                                "Muzzle"
                            )

                            if v17 then
                                for _, val_1 in pairs(
                                    (if SkinAssets.GunSkinMuzzleParticle[v19].Muzzle:FindFirstChild(
                                        "Different_GunMuzzle"
                                    ) then SkinAssets.GunSkinMuzzleParticle[v19].Muzzle.Different_GunMuzzle[v20] else SkinAssets.GunSkinMuzzleParticle[v19].Muzzle):GetChildren()
                                ) do
                                    local v42 = val_1:GetAttribute("EmitCount") or 1
                                    local v43 = val_1:Clone()
                                    v43.Parent = v17
                                    v43:Emit(v42)
                                    task.delay(v43.Lifetime.Max, function() -- line: 312
                                        -- upvalues:
                                        --  [1] v43 (copy)

                                        v43:Destroy()
                                    end)
                                end
                            end
                        else
                            local children = SkinAssets.GunSkinMuzzleParticle[v19]:GetChildren()
                            local v44 = children[math.random(#children)]:Clone()
                            v44.Parent = v22
                            v44:Emit(v44.Rate)
                        end
                    end

                    v27 = true
                end

                if SkinAssets.GunBeam:FindFirstChild(v19) then
                    if SkinAssets.GunBeam[v19]:FindFirstChild("GunBeam") then
                        if SkinAssets.GunBeam[v19].GunBeam:IsA("BasePart") then
                            if SkinAssets.GunBeam[v19].GunBeam:FindFirstChild("Different_GunBeam") then
                                if SkinAssets.GunBeam[v19].GunBeam.Different_GunBeam[v20].GunBeam:IsA(
                                    "BasePart"
                                ) then
                                    v26 = SkinAssets.GunBeam[v19].GunBeam.Different_GunBeam[v20].GunBeam:Clone()
                                else
                                    v28 = SkinAssets.GunBeam[v19].GunBeam.Different_GunBeam[v20].GunBeam:Clone()
                                end
                            else
                                v26 = SkinAssets.GunBeam[v19].GunBeam:Clone()
                            end
                        else
                            v28 = SkinAssets.GunBeam[v19].GunBeam:Clone()
                        end
                    elseif SkinAssets.GunBeam[v19]:FindFirstChild(v20) then
                        if SkinAssets.GunBeam[v19][v20] and SkinAssets.GunBeam[v19][v20]:IsA(
                            "BasePart"
                        ) then
                            v26 = SkinAssets.GunBeam[v19][v20]:Clone()
                        else
                            v28 = game.ReplicatedStorage.GunBeam:Clone()
                        end
                    else
                        v28 = game.ReplicatedStorage.GunBeam:Clone()
                    end
                else
                    v28 = game.ReplicatedStorage.GunBeam:Clone()
                    v28.Color = BeamColor and ColorSequence.new(BeamColor) or v28.Color
                end
            else
                v28 = game.ReplicatedStorage.GunBeam:Clone()
                v28.Color = BeamColor and ColorSequence.new(BeamColor) or v28.Color
            end
        else
            v28 = game.ReplicatedStorage.GunBeam:Clone()
            v28.Color = BeamColor and ColorSequence.new(BeamColor) or v28.Color
        end
    elseif Handle then
        local v48 = Handle:FindFirstAncestorWhichIsA("Tool")

        if v48 then
            v48 = Handle:FindFirstAncestorWhichIsA("Tool").Name
        end

        if v48 and v19 and v19 ~= "" then
            if Muzzles:FindFirstChild(v19) then
                if not IsReflecting then
                    if Muzzles[v19]:FindFirstChild("Muzzle") then
                        if
                            Handle.Parent:FindFirstChild("Default")
                            and Handle.Parent.Default:FindFirstChild("Mesh")
                            and Handle.Parent.Default.Mesh:FindFirstChild("Default")
                            and Handle.Parent.Default.Mesh.Default:FindFirstChild("Muzzle")
                        then
                            for _, val_2 in pairs(
                                (if Muzzles[v19].Muzzle:FindFirstChild("Different_GunMuzzle") then Muzzles[v19].Muzzle.Different_GunMuzzle[v48] else Muzzles[v19].Muzzle):GetChildren()
                            ) do
                                local v51 = val_2:GetAttribute("EmitCount") or 1
                                local v52 = val_2:Clone()
                                v52.Parent, v33 = Handle.Parent.Default.Mesh.Default.Muzzle, v51
                                v52:Emit(v33)
                                task.delay(v52.Lifetime.Max, function() -- line: 383
                                    -- upvalues:
                                    --  [1] v52 (copy)

                                    v52:Destroy()
                                end)
                            end
                        end
                    else
                        local children_1 = Muzzles[v19]:GetChildren()
                        local v53 = children_1[math.random(#children_1)]:Clone()
                        v53.Parent = v22
                        v53:Emit(v53.Rate)
                    end
                end

                v27 = true
            end

            local v55 = BulletColors_m.CheckBullet(Handle.Parent.Name, { Color = v19 })

            if v55 then
                v28 = Instance.new("Beam")
                v28.Name = "GunBeam"
                v28.FaceCamera = true
                v28.LightInfluence = 0.1
                v28.Brightness = 0.5
                v28.Segments = 1000
                v28.TextureLength = 0.5

                if BulletEffect then
                    v28.Color = v55.BeamColor
                    v28.TextureLength = BulletEffect.Length
                    v28.LightEmission = v55.BeamLight
                    v28.Brightness = v55.Brightness
                    v28.Width0 = BulletEffect.Width0
                    v28.Width1 = BulletEffect.Width1
                    v28.Transparency = NumberSequence.new(
                        BulletEffect.Transparency,
                        BulletEffect.Transparency
                    )
                    v28.Texture = BulletEffect.EffectTexture
                    v28.TextureMode = Enum.TextureMode.Static
                else
                    v28.Color = v55.BeamColor
                    v28.LightEmission = v55.BeamLight
                    v28.Brightness = v55.Brightness
                    v28.Width0 = v55.Width0
                    v28.Width1 = v55.Width1
                    v28.Transparency = v55.transparency

                    if v55.texture then
                        v28.Texture = v55.texture
                    else
                        v28.Texture = "rbxassetid://1215691065"
                    end
                end
            else
                v28 = game.ReplicatedStorage.GunBeam:Clone()
                v28.Color = BeamColor and ColorSequence.new(BeamColor) or v28.Color

                if BulletEffect then
                    v28.Texture = BulletEffect.EffectTexture
                    v28.Width0 = BulletEffect.Width0
                    v28.Width1 = BulletEffect.Width1
                    v28.TextureLength = BulletEffect.Length
                    v28.TextureMode = Enum.TextureMode.Static
                    v28.Transparency = NumberSequence.new(
                        BulletEffect.Transparency,
                        BulletEffect.Transparency
                    )
                end
            end
        else
            v28 = game.ReplicatedStorage.GunBeam:Clone()
            v28.Color = BeamColor and ColorSequence.new(BeamColor) or v28.Color

            if BulletEffect then
                v28.Texture = BulletEffect.EffectTexture
                v28.Width0 = BulletEffect.Width0
                v28.Width1 = BulletEffect.Width1
                v28.TextureLength = BulletEffect.Length
                v28.TextureMode = Enum.TextureMode.Static
                v28.Transparency = NumberSequence.new(
                    BulletEffect.Transparency,
                    BulletEffect.Transparency
                )
            end
        end
    else
        v28 = game.ReplicatedStorage.GunBeam:Clone()
        v28.Color = BeamColor and ColorSequence.new(BeamColor) or v28.Color

        if BulletEffect then
            v28.Texture = BulletEffect.EffectTexture
            v28.Width0 = BulletEffect.Width0
            v28.Width1 = BulletEffect.Width1
            v28.TextureLength = BulletEffect.Length
            v28.TextureMode = Enum.TextureMode.Static
            v28.Transparency = NumberSequence.new(
                BulletEffect.Transparency,
                BulletEffect.Transparency
            )
        end
    end

    if _G.Tracers == true then
        task.spawn(function() -- line: 472
            -- upvalues:
            --  [1] v26 (ref)
            --  [2] v21 (copy)
            --  [3] v24 (ref)
            --  [4] EvalColorSequence (ref)
            --  [5] TweenService (ref)
            --  [6] v23 (ref)
            --  [7] v25 (ref)
            --  [8] v19 (ref)
            --  [9] SkinAssets (ref)

            if v26 then
                v26.Anchored = true
                v26.CanCollide = false
                v26.CanQuery = false
                v26.CFrame = CFrame.new(v21, v24)
                local v64 = v26.CFrame * CFrame.new(0, 0, -(v24 - v21).Magnitude)
                v26.Parent = workspace.Ignored
                task.delay((v24 - v21).Magnitude / 100 + 5, function() -- line: 481
                    -- upvalues:
                    --  [1] v26 (ref)

                    if v26 then
                        v26:Destroy()
                        v26 = nil
                    end
                end)

                if v26:GetAttribute("SpecialEffects") then
                    for _, val_3 in pairs(v26:GetDescendants()) do
                        if val_3:IsA("Trail") and val_3:GetAttribute("ColorRandom") then
                            local ColorRandom_1 = val_3:GetAttribute("ColorRandom")
                            val_3.Color = ColorSequence.new(
                                EvalColorSequence(ColorRandom_1, math.random())
                            )
                        end
                    end
                end

                local v68 = TweenService
                local v69 = v26
                local tweenInfo = TweenInfo.new(0.05, Enum.EasingStyle.Linear)
                local v71 = v68:Create(
                    v69,
                    tweenInfo,
                    { CFrame = v26.CFrame * CFrame.new(0, 0, -0.1) }
                )
                v71:Play()
                task.wait(0.05)

                if v71.PlaybackState ~= Enum.PlaybackState.Completed then
                    v71:Pause()
                end

                v71 = nil

                if if not _G.Reduce_Lag then v26:GetAttribute("LOWGFX") else not v26:GetAttribute(
                    "NoSlow"
                ) or v26:GetAttribute("LOWGFX") then
                    v26.CFrame = v64
                else
                    v71 = TweenService:Create(
                        v26,
                        TweenInfo.new((v24 - v21).Magnitude / 350, Enum.EasingStyle.Linear),
                        { CFrame = v64 }
                    )
                    v71:Play()
                    task.wait((v24 - v21).Magnitude / 350)
                end

                if v26:FindFirstChild("Impact") and v23 and v25 and not v23.Parent:FindFirstChild(
                    "Humanoid"
                ) then
                    if v71 and v71.PlaybackState ~= Enum.PlaybackState.Completed then
                        task.wait(0.05)
                    end

                    if not v26:FindFirstChild("NoNormal") then
                        v26.CFrame = CFrame.new(v24, v24 - v25)
                    end

                    for _, val_4 in pairs(v26.Impact:GetChildren()) do
                        if val_4:IsA("ParticleEmitter") then
                            val_4:Emit(val_4:GetAttribute("EmitCount") or 1)
                        end
                    end
                else
                    for _, val_5 in pairs(v26:GetChildren()) do
                        if val_5:IsA("BasePart") then
                            val_5.Transparency = 1
                        end
                    end
                end

                if v26 then
                    for _, val_6 in pairs(v26:GetDescendants()) do
                        if val_6:IsA("ParticleEmitter") then
                            val_6.Enabled = false
                        end
                    end

                    return
                end
            else
                local v78 = v23
                local isDescendant = v23:IsDescendantOf(workspace.MAP)
                local v80 = v19

                if
                    v78
                    and isDescendant
                    and v80
                    and SkinAssets.GunBeam:FindFirstChild(v19)
                    and SkinAssets.GunBeam[v19]:FindFirstChild("Impact")
                then
                    local v83 = SkinAssets.GunBeam[v19].Impact:Clone()
                    v83.Parent = workspace.Ignored
                    v83:PivotTo(
                        CFrame.new(v24, v24 + v25 * 5) * CFrame.Angles(-1.5707963267948966, 0, 0)
                    )

                    for _, val_7 in pairs(v83:GetDescendants()) do
                        if val_7:IsA("ParticleEmitter") then
                            val_7:Emit(val_7:GetAttribute("EmitCount") or 1)
                        end
                    end

                    task.delay(1.5, function() -- line: 554
                        -- upvalues:
                        --  [1] v83 (ref)

                        if v83 then
                            v83:Destroy()
                            v83 = nil
                        end
                    end)
                end
            end
        end)
    end

    task.spawn(function() -- line: 564
        -- upvalues:
        --  [1] v37 (copy)
        --  [2] Handle (copy)
        --  [3] v27 (ref)
        --  [4] TweenService (ref)

        local PointLight = Instance.new("PointLight")
        PointLight.Brightness = 0.1
        PointLight.Range = 1
        PointLight.Shadows = true
        PointLight.Color = Color3.new(1, 1, 1)
        PointLight.Parent = v37
        local ShootBBGUI = Handle:FindFirstChild("ShootBBGUI")

        if ShootBBGUI and not v27 then
            local Shoot = ShootBBGUI:FindFirstChild("Shoot")

            if Shoot then
                Shoot.Size = UDim2.new(0, 0, 0, 0)
                Shoot.ImageTransparency = 1
                Shoot.Visible = true
                TweenService:Create(
                    Shoot,
                    TweenInfo.new(0.4, Enum.EasingStyle.Bounce, Enum.EasingDirection.In),
                    { Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 0.4 }
                ):Play()
                TweenService:Create(
                    PointLight,
                    TweenInfo.new(0.4, Enum.EasingStyle.Bounce, Enum.EasingDirection.In),
                    { Range = 0 }
                ):Play()
                wait(0.4)

                if _G.Tracers == true then
                    v37:Destroy()
                end

                TweenService:Create(
                    Shoot,
                    TweenInfo.new(0.2, Enum.EasingStyle.Bounce, Enum.EasingDirection.In),
                    { Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 1 }
                ):Play()
                wait(0.2)
                Shoot.Visible = false
            end
        end
    end)

    if v28 then
        v28.Attachment0 = v22
        v28.Attachment1 = v38
        v28.TextureSpeed = 0
        v28.Name = "NewGunBeam"
        v28.Parent = v37

        if BulletEffect and _G.Tracers == true then
            v28.Texture = BulletEffect.EffectTexture
            v28.Width0 = BulletEffect.Width0
            v28.Width1 = BulletEffect.Width1
            v28.TextureLength = BulletEffect.Length
            v28.TextureMode = Enum.TextureMode.Static
            v28.Transparency = NumberSequence.new(
                BulletEffect.Transparency,
                BulletEffect.Transparency
            )
        end

        if BulletType == "Animated" and _G.Tracers ~= true then
            task.delay(0.25, function() -- line: 620
                -- upvalues:
                --  [1] v28 (ref)

                game.TweenService:Create(
                    v28,
                    TweenInfo.new(0.6, Enum.EasingStyle.Exponential),
                    { Width0 = 0, Width1 = 0 }
                ):Play()
            end)
        end
    end

    if Shooter == LocalPlayer.Character and workspace:GetServerTimeNow() - serverTimestamp > 0.95 then
        PlayerShot(Handle)
    end

    if not t_1[Handle] then
        task.spawn(GunSoundPlay_m.SoundPlay, Handle, true)
        t_1[Handle] = true
        task.delay(0.021, function() -- line: 636
            -- upvalues:
            --  [1] t_1 (ref)
            --  [2] Handle (copy)

            t_1[Handle] = nil
        end)
    end

    if game.Lighting:GetAttribute("printhits") then
        local v91 = v23

        if v91 then
            v91:GetFullName()
        end
    end

    if _G.Tracers == true then
        return v24, v23, v25
    end

    return v24, v23, v25, BulletColors_m.CheckBullet(Handle.Parent.Name, { Color = v19 })
end

return t_2
