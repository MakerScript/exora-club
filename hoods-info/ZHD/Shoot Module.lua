-- Script Path: game:GetService("ReplicatedStorage").Modules.GunHandler
-- Took 0.17s to decompile.
-- Executor: Madium (2.0.0)

local t = { "[TacticalShotgun]" }
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local CurrentCamera = workspace.CurrentCamera
local TweenService = game:GetService("TweenService")
game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local _ = function(arg1, arg2) --[[ crowdEmit ]] -- line: 12
    if arg2 or type(arg1) ~= "number" or arg1 <= 1 then
        return arg1
    end

    local v1 = _G.CrowdParticleScale or 1

    if v1 >= 1 then
        return arg1
    end

    return (math.max(1, (math.floor(arg1 * v1 + 0.5))))
end

local mouse = LocalPlayer:GetMouse()
local SkinAssets = ReplicatedStorage.SkinAssets
local decodedValue = game:GetService("HttpService"):JSONDecode(
    SkinAssets:GetAttribute("OnDemandEffects") or "{}"
)
local t_1 = setmetatable({}, { __mode = "k" })
local ContentProvider = game:GetService("ContentProvider")

for _, val in ipairs({ "GunBeam", "GunSkinMuzzleParticle" }) do
    local v2 = SkinAssets:FindFirstChild(val)

    if v2 then
        v2.ChildAdded:Connect(function(child_2: Instance) -- line: 28
            -- upvalues:
            --  [1] ContentProvider (copy)

            task.defer(function() -- line: 29
                -- upvalues:
                --  [1] ContentProvider (ref)
                --  [2] child_2 (copy)

                pcall(function() -- line: 30
                    -- upvalues:
                    --  [1] ContentProvider (ref)
                    --  [2] child_2 (ref)

                    ContentProvider:PreloadAsync({ child_2 })
                end)
            end)
        end)
    end
end

local _ = function(arg4, arg5) --[[ findEffect ]] -- line: 36
    -- upvalues:
    --  [1] t_1 (copy)

    local v3 = arg4:FindFirstChild(arg5)

    if not v3 then
        return nil
    end

    if not t_1[v3] then
        local EffectDescendants = v3:GetAttribute("EffectDescendants")

        if EffectDescendants and EffectDescendants > #v3:GetDescendants() then
            return nil
        end

        t_1[v3] = true
    end

    return v3
end

local function shotEffects(arg6, arg7) -- line: 47
    -- upvalues:
    --  [1] decodedValue (copy)
    --  [2] SkinAssets (copy)
    --  [3] t_1 (copy)

    local v4 = if not arg6 then arg7 else if arg6 == "" then arg7 else arg6 or arg7
    local v5 = v4

    if v5 then
        v5 = decodedValue[v4]
    end

    if not v5 or (if not arg6 then not v5.muzzle else not (arg6 ~= "") and not v5.muzzle) then
        return
    end

    local v6 = v5.beam

    if v6 then
        local v7 = SkinAssets.GunBeam:FindFirstChild(v4)

        if not v7 then
            v6 = nil
        elseif not t_1[v7] then
            local EffectDescendants_1 = v7:GetAttribute("EffectDescendants")

            if EffectDescendants_1 and EffectDescendants_1 > #v7:GetDescendants() then
                v6 = nil
            else
                t_1[v7] = true
                v6 = v7
            end
        else
            v6 = v7
        end
    end

    local v8 = v5.muzzle

    if v8 then
        local v9 = SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v4)

        if not v9 then
            return v6, nil
        end

        if not t_1[v9] then
            local EffectDescendants_2 = v9:GetAttribute("EffectDescendants")

            if EffectDescendants_2 and EffectDescendants_2 > #v9:GetDescendants() then
                return v6, nil
            end

            t_1[v9] = true
        end

        v8 = v9
    end

    return v6, v8
end

local v10 = nil
local v11 = nil
local v12 = nil
local v13 = nil
local serverTimestamp = workspace:GetServerTimeNow()
local GunSoundPlay_m = require(ReplicatedStorage:WaitForChild("GunSoundPlay"))
local LaserRifleEffects_m = require(script.Parent:WaitForChild("LaserRifleEffects"))
local SniperEffects_m = require(script.Parent:WaitForChild("SniperEffects"))
local BulletColorCatalog_m = require(script.Parent:WaitForChild("BulletColorCatalog"))
local WinterImpacts_m = require(script.Parent:WaitForChild("WinterImpacts"))

local function getBulletEffectsParent() -- line: 65
    local Ignored = workspace:FindFirstChild("Ignored")

    if not Ignored then
        return workspace
    end

    local Siren = Ignored:FindFirstChild("Siren")
    local v19 = Siren

    if v19 then
        v19 = Siren:FindFirstChild("Radius")
    end

    if v19 then
        return v19
    end

    v19 = Ignored:FindFirstChild("BulletEffects")

    if not v19 then
        v19 = Instance.new("Folder")
        v19.Name = "BulletEffects"
        v19.Parent = Ignored
    end

    return v19
end

local _ = function(arg8, arg9) --[[ InterpolateColor ]] -- line: 86
    if arg9 == 0 then
        return arg8.Keypoints[1].Value
    end

    if arg9 == 1 then
        return arg8.Keypoints[#arg8.Keypoints].Value
    end

    for index = 1, #arg8.Keypoints - 1 do
        local v20 = arg8.Keypoints[index]
        local v21 = arg8.Keypoints[index + 1]

        if arg9 >= v20.Time and arg9 < v21.Time then
            local v22 = (arg9 - v20.Time) / (v21.Time - v20.Time)

            return Color3.new(
                (v21.Value.R - v20.Value.R) * v22 + v20.Value.R,
                (v21.Value.G - v20.Value.G) * v22 + v20.Value.G,
                (v21.Value.B - v20.Value.B) * v22 + v20.Value.B
            )
        end
    end
end

local _ = function(arg10, arg11) --[[ isGoldenAgeRevolver ]] -- line: 107
    if arg10 ~= "[Revolver]" or not arg11 then
        return false
    end

    return if string.find(string.lower(arg11), "golden age", 1, true) == nil then false else true
end

local function activateGunBeamEffects(arg12, arg13) -- line: 115
    local v25

    for _, descendant in pairs(arg12:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local EmitCount = descendant:GetAttribute("EmitCount")

            if EmitCount then
                if arg13 or type(EmitCount) ~= "number" or EmitCount <= 1 then
                    v25 = EmitCount
                else
                    local v26 = _G.CrowdParticleScale or 1
                    v25 = if v26 >= 1 then EmitCount else math.max(
                        1,
                        (math.floor(EmitCount * v26 + 0.5))
                    )
                end

                descendant:Emit(v25)
            else
                descendant.Enabled = true
            end
        elseif descendant:IsA("Trail") or descendant:IsA("Beam") then
            descendant.Enabled = true
        end
    end
end

local function applyBulletColor(arg14, arg15) -- line: 130
    if not arg14 or not arg15 or typeof(arg14) ~= "Instance" then
        return
    end

    local gradient = ColorSequence.new(arg15)
    local t_4 = { arg14 }

    for _, descendant_1 in ipairs(arg14:GetDescendants()) do
        table.insert(t_4, descendant_1)
    end

    for _, val_1 in ipairs(t_4) do
        if val_1:IsA("ParticleEmitter") or val_1:IsA("Trail") or val_1:IsA("Beam") then
            val_1.Color = gradient
            val_1:SetAttribute("BulletColorOverride", true)
        elseif val_1:IsA("PointLight") or val_1:IsA("SpotLight") or val_1:IsA("SurfaceLight") then
            val_1.Color = arg15
        end
    end
end

local t_5 = setmetatable({}, { __mode = "k" })

local _ = function(arg16, arg17, arg18) --[[ effectTint ]] -- line: 146
    -- upvalues:
    --  [1] SkinAssets (copy)
    --  [2] ReplicatedStorage (copy)

    if arg17 then
        return ColorSequence.new(arg17)
    end

    local v28 = arg16

    if v28 then
        v28 = arg16:GetAttribute("SkinName")
    end

    local v29 = arg18 or arg16 and arg16.Parent and arg16.Parent.Name
    local v30 = v28

    if v30 then
        v30 = SkinAssets.GunBeam:FindFirstChild(v28)
    end

    local v31 = v30

    if v31 then
        v31 = v30:FindFirstChild("GunBeam")
    end

    v30 = v31

    if v30 then
        v30 = v31:FindFirstChild("Different_GunBeam")
    end

    local v32 = v30

    if v32 then
        v32 = v30:FindFirstChild(v29)
    end

    if v32 and v32:FindFirstChild("GunBeam") then
        v31 = v32.GunBeam
    end

    if v31 and (v31:IsA("Beam") or v31:IsA("Trail") or v31:IsA("ParticleEmitter")) then
        return v31.Color
    end

    if v31 then
        for _, val_2 in ipairs({ "Beam", "Trail", "ParticleEmitter" }) do
            for _, val_3 in ipairs(v31:GetDescendants()) do
                if val_3:IsA(val_2) then
                    return val_3.Color
                end
            end
        end

        if v31:IsA("BasePart") then
            return ColorSequence.new(v31.Color)
        end
    end

    v32 = v28

    if v32 then
        v32 = SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v28)
    end

    if v32 then
        for _, val_4 in ipairs(v32:GetDescendants()) do
            if val_4:IsA("ParticleEmitter") then
                return val_4.Color
            end
        end
    end

    return ReplicatedStorage.GunBeam.Color
end

local t_7 = { Color3.new(1, 1, 1), Color3.fromRGB(150, 214, 255), Color3.fromRGB(206, 216, 228) }

local _ = function(arg19) --[[ frostColor ]] -- line: 173
    -- upvalues:
    --  [1] t_7 (copy)

    task.spawn(function() -- line: 174
        -- upvalues:
        --  [1] arg19 (copy)
        --  [2] t_7 (ref)

        local clockTime = os.clock()

        while true do
            if not arg19.Parent then
                break
            end

            local v35 = (os.clock() - clockTime) * 4
            local floorValue_2 = math.floor(v35)
            local v36 = v35 - floorValue_2
            local v37 = t_7[floorValue_2 % 3 + 1]
            local v38 = t_7[(floorValue_2 + 1) % 3 + 1]
            local v39 = t_7[(floorValue_2 + 2) % 3 + 1]
            arg19.Color = ColorSequence.new(
                {
                    ColorSequenceKeypoint.new(0, v37:Lerp(v38, v36)),
                    ColorSequenceKeypoint.new(0.5, v38:Lerp(v39, v36)),
                    ColorSequenceKeypoint.new(1, v39:Lerp(v37, v36))
                }
            )
            task.wait(0.04)
        end
    end)
end

local function bulletEffect(
    arg20,
    arg21,
    arg22,
    arg23,
    arg24,
    arg25,
    arg26,
    arg27
) -- line: 193
    -- upvalues:
    --  [1] BulletColorCatalog_m (copy)
    --  [2] TweenService (copy)
    --  [3] t_5 (copy)
    --  [4] getBulletEffectsParent (copy)
    --  [5] LocalPlayer (copy)

    local v43 = BulletColorCatalog_m.Effects[arg24]
    local Value = arg26.Keypoints[1].Value
    local Value_1 = arg26.Keypoints[#arg26.Keypoints].Value
    local t_9 = {}

    local function layer(
        arg28,
        arg29,
        arg30,
        arg31,
        arg32,
        arg33
    ) -- line: 197
        -- upvalues:
        --  [1] arg21 (copy)
        --  [2] arg22 (copy)
        --  [3] arg20 (copy)
        --  [4] t_9 (copy)

        local Beam = Instance.new("Beam")
        Beam.Name = arg28
        Beam.FaceCamera = true
        local v44 = arg32 or arg21
        local v45 = arg33 or arg22
        Beam.Attachment0 = v44
        Beam.Attachment1 = v45
        Beam.Width0, Beam.Width1 = arg29, arg29 * 0.45
        local sequence = NumberSequence.new(arg30)
        Beam.Color = arg31
        Beam.Transparency = sequence
        Beam.LightEmission, Beam.LightInfluence = 1, 0
        Beam.Brightness, Beam.Segments = 3, 12
        Beam.Parent = arg20
        table.insert(t_9, { beam = Beam, opacity = arg30 })

        return Beam
    end

    local v46 = v43.width
    local v47 = layer("EffectBeam", v46, if v43.shape ~= "ghost" then 0.12 else 0.55, arg26)
    layer("EffectGlow", v46 * 3.2, 0.72, arg26)

    if not _G.Reduce_Lag then
        layer(
            "EffectCore",
            v46 * 0.25,
            0.08,
            ColorSequence.new(Value:Lerp(Color3.new(1, 1, 1), 0.85))
        )
    end

    if v43.shape == "ribbon" or v43.shape == "wave" or v43.shape == "twin" or v43.shape == "split" then
        local v52 = layer("EffectRibbon", v46 * 0.6, 0.35, arg26)
        v52.CurveSize0, v52.CurveSize1 = v43.curve, -v43.curve

        if v43.shape ~= "ribbon" and not _G.Reduce_Lag then
            local v54 = layer("EffectTwin", v46 * 0.6, 0.35, ColorSequence.new(Value_1, Value))
            v54.CurveSize0, v54.CurveSize1 = -v43.curve, v43.curve
        end

        if v43.shape == "wave" then
            v47.CurveSize0, v47.CurveSize1 = v43.curve * 0.3, -v43.curve * 0.3
        end
    elseif v43.shape == "bolt" or v43.shape == "pulse" then
        local v55 = arg21
        local v56 = if not _G.Reduce_Lag then 6 else 3
        local v59

        for index_1 = 1, v56 do
            local v57 = if index_1 ~= v56 then Instance.new("Attachment") else arg22 or Instance.new(
                "Attachment"
            )

            if index_1 ~= v56 then
                if v43.shape == "bolt" then
                    v59 = (if index_1 % 2 ~= 0 then 1 else -1) * v43.curve or 0
                else
                    v59 = 0
                end

                v57.Position = arg21.Position:Lerp(arg22.Position, index_1 / v56) + Vector3.new(
                    v59,
                    0,
                    0
                )
                v57.Parent = arg20
            end

            v59 = layer(
                "EffectSegment" .. index_1,
                v46,
                0.15,
                arg26,
                v55,
                v57
            )
            local v62 = v43.shape == "pulse" and v46 * 2 or v46
            v59.Width0 = v62
            v62 = if v43.shape ~= "pulse" then v46 else v46 * 0.1 or v46
            v59.Width1 = v62
            v55 = v57
        end

        v47.Transparency = NumberSequence.new(0.8)
    elseif v43.shape == "comet" then
        v47.Width0, v47.Width1 = v46 * 2.5, v46 * 0.15
    elseif v43.shape == "ghost" then
        v47.Width0, v47.Width1 = v46 * 0.4, v46 * 2
    elseif v43.shape == "needle" then
        v47.Width0, v47.Width1 = v46, v46 * 0.08
    end

    local _ = function(arg34, arg35, arg36, arg37) --[[ offsetAttachment ]] -- line: 246
        -- upvalues:
        --  [1] arg20 (copy)

        local Attachment = Instance.new("Attachment")
        Attachment.Name = arg34
        Attachment.Position = arg35.Position + Vector3.new(arg36, 0, arg37 or 0)
        Attachment.Parent = arg20

        return Attachment
    end

    if v43.style == "candycorn" then
        v47.Transparency = NumberSequence.new(0.88)
        t_9[1].opacity = 0.88
        local t_11 = {
            Color3.fromRGB(255, 238, 173),
            Color3.fromRGB(255, 133, 53),
            Color3.fromRGB(255, 211, 78)
        }
        local v63 = if _G.Reduce_Lag then { 2 } or { 1, 2, 3 } else { 1, 2, 3 }

        for _, val_5 in ipairs(v63) do
            local v64 = (val_5 - 2) * v46 * 0.8
            local v65 = "CandyCornStart" .. val_5
            local v66 = t_11[val_5]
            local Attachment_1 = Instance.new("Attachment")
            Attachment_1.Name = v65
            Attachment_1.Position = arg21.Position + Vector3.new(v64, 0, 0)
            Attachment_1.Parent = arg20
            local v67 = "CandyCornEnd" .. val_5
            local Attachment_2 = Instance.new("Attachment")
            Attachment_2.Name = v67
            Attachment_2.Position = arg22.Position + Vector3.new(v64, 0, 0)
            Attachment_2.Parent = arg20
            layer(
                "CandyCornStripe" .. val_5,
                v46 * 0.38,
                0.08,
                ColorSequence.new(v66),
                Attachment_1,
                Attachment_2
            ).Width1 = v46 * 0.08
        end
    else
        local v71, v74

        if v43.style == "mist" then
            v71 = if not _G.Reduce_Lag then { -1, 1 } else { -1 } or { -1, 1 }

            for key_8, val_6 in ipairs(v71) do
                local v72 = "GraveMistStart" .. key_8
                local v73 = val_6 * v46 * 0.8
                v74 = Instance.new("Attachment")
                v74.Name = v72
                v74.Position = arg21.Position + Vector3.new(v73, 0, 0)
                v74.Parent = arg20
                local v76 = "GraveMistEnd" .. key_8
                local v77 = -val_6 * v46 * 0.8
                local Attachment_3 = Instance.new("Attachment")
                Attachment_3.Name = v76
                Attachment_3.Position = arg22.Position + Vector3.new(v77, 0, 0)
                Attachment_3.Parent = arg20
                local v81 = layer(
                    "GraveMistWisp" .. key_8,
                    v46 * 1.2,
                    0.82,
                    ColorSequence.new(Value_1, Value),
                    v74,
                    Attachment_3
                )
                v81.CurveSize0, v81.CurveSize1 = val_6 * v43.curve * 1.8, -val_6 * v43.curve * 1.8
            end
        elseif v43.style == "web" then
            v47.Transparency = NumberSequence.new(0.72)
            t_9[1].opacity, v71 = 0.72, arg21
            local v82 = if not _G.Reduce_Lag then 5 else 3
            local v83, v85, v86

            for index_2 = 1, v82 do
                if index_2 == v82 then
                    v74 = arg22

                    if not v74 then
                        v83 = "MoonlitWebNode" .. index_2
                        v85 = (if index_2 % 2 == 0 then -1 else 1) * v46 * 1.25
                        v86 = (arg22.Position.Z - arg21.Position.Z) * (index_2 / v82)
                        v74 = Instance.new("Attachment")
                        v74.Name = v83
                        v74.Position = arg21.Position + Vector3.new(v85, 0, v86 or 0)
                        v74.Parent = arg20
                    end
                else
                    v83 = "MoonlitWebNode" .. index_2
                    v85 = (if index_2 % 2 == 0 then -1 else 1) * v46 * 1.25
                    v86 = (arg22.Position.Z - arg21.Position.Z) * (index_2 / v82)
                    v74 = Instance.new("Attachment")
                    v74.Name = v83
                    v74.Position = arg21.Position + Vector3.new(v85, 0, v86 or 0)
                    v74.Parent = arg20
                end

                layer(
                    "MoonlitWebStrand" .. index_2,
                    v46 * 0.48,
                    0.18,
                    ColorSequence.new(Value, Value_1),
                    v71,
                    v74
                ).LightEmission, v71 = 0.75, v74
            end
        elseif
            v43.style == "witchlight"
            or v43.style == "frosted"
            or v43.style == "pumpkin"
            or v43.style == "hearth"
            or v43.style == "blood"
        then
            local v91 = layer(
                "HalloweenAccent",
                v46 * 0.34,
                0.16,
                ColorSequence.new(Value_1, Value)
            )
            v91.CurveSize0, v91.CurveSize1 = -v43.curve * 0.65, v43.curve * 0.65
        end
    end

    local v92 = ({
        pumpkin = "\240\159\142\131",
        candycorn = "\240\159\141\172",
        mist = "\240\159\145\187",
        witchlight = "\240\159\148\174",
        web = "\240\159\149\184\239\184\143",
        hearth = "\240\159\148\165",
        blood = "\240\159\169\184"
    })[v43.style]

    if v92 then
        v46 = if not _G.Reduce_Lag then 2 else 1
        local Magnitude = (arg22.WorldPosition - arg21.WorldPosition).Magnitude

        if Magnitude >= 10 then
            for index_3 = 1, v46 do
                local Attachment_4 = Instance.new("Attachment")
                Attachment_4.Name = "TrailEmojiAnchor" .. index_3
                Attachment_4.Position = Vector3.new(0, 0, -Magnitude * (index_3 / (v46 + 1)))
                Attachment_4.Parent = arg20
                local TrailEmoji_BillboardGui = Instance.new("BillboardGui")
                TrailEmoji_BillboardGui.Name = "TrailEmoji"
                TrailEmoji_BillboardGui.Adornee = Attachment_4
                TrailEmoji_BillboardGui.Size = UDim2.fromOffset(18, 18)
                TrailEmoji_BillboardGui.AlwaysOnTop = false
                TrailEmoji_BillboardGui.LightInfluence = 0
                TrailEmoji_BillboardGui.MaxDistance = 160
                TrailEmoji_BillboardGui.Parent = arg20
                local Glyph_TextLabel = Instance.new("TextLabel")
                Glyph_TextLabel.Name = "Glyph"
                Glyph_TextLabel.BackgroundTransparency = 1
                Glyph_TextLabel.Size = UDim2.fromScale(1, 1)
                Glyph_TextLabel.Font = Enum.Font.GothamBold
                Glyph_TextLabel.Text = v92
                Glyph_TextLabel.TextSize = 15
                Glyph_TextLabel.TextColor3 = v43.color:Lerp(Color3.new(1, 1, 1), 0.2)
                Glyph_TextLabel.TextStrokeColor3 = v43.color:Lerp(Color3.new(), 0.45)
                Glyph_TextLabel.TextStrokeTransparency = 0.2
                Glyph_TextLabel.Parent = TrailEmoji_BillboardGui
                TweenService:Create(
                    Glyph_TextLabel,
                    TweenInfo.new(
                        v43.life * 0.6,
                        Enum.EasingStyle.Quad,
                        Enum.EasingDirection.Out,
                        0,
                        false,
                        v43.life * 0.4
                    ),
                    { TextTransparency = 1, TextStrokeTransparency = 1 }
                ):Play()
            end
        end
    end

    arg20:SetAttribute("BulletEffect", arg24)
    arg20:SetAttribute("EffectShape", v43.shape)
    task.spawn(function() -- line: 339
        -- upvalues:
        --  [1] v43 (copy)
        --  [2] arg20 (copy)
        --  [3] t_9 (copy)

        task.wait(v43.life * 0.4)

        for index_4 = 1, 5 do
            if not arg20.Parent then
                return
            end

            for _, val_7 in t_9 do
                val_7.beam.Transparency = NumberSequence.new(
                    val_7.opacity + (1 - val_7.opacity) * index_4 / 5
                )
            end

            task.wait(v43.life * 0.6 / 5)
        end

        arg20:Destroy()
    end)
    local clockTime_1 = os.clock()

    if arg23 and not arg25 and clockTime_1 - (t_5[arg23] or -math.huge) > 0.045 then
        t_5[arg23] = clockTime_1
        local BulletEffectMuzzle_Part = Instance.new("Part")
        BulletEffectMuzzle_Part.Name = "BulletEffectMuzzle"
        BulletEffectMuzzle_Part.Shape = Enum.PartType.Ball
        BulletEffectMuzzle_Part.Anchored, BulletEffectMuzzle_Part.CanCollide, BulletEffectMuzzle_Part.CanTouch, BulletEffectMuzzle_Part.CanQuery = true, false, false, false
        BulletEffectMuzzle_Part.Material, BulletEffectMuzzle_Part.Color = Enum.Material.Neon, Value
        BulletEffectMuzzle_Part.Size, BulletEffectMuzzle_Part.CFrame = Vector3.new(0.15, 0.15, 0.15), arg20.CFrame
        local v95 = arg27 or getBulletEffectsParent()
        BulletEffectMuzzle_Part.Parent = v95
        v95 = Instance.new("Attachment", BulletEffectMuzzle_Part)
        local BulletEffectSparks_ParticleEmitter = Instance.new("ParticleEmitter")
        BulletEffectSparks_ParticleEmitter.Name = "BulletEffectSparks"
        BulletEffectSparks_ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        BulletEffectSparks_ParticleEmitter.Enabled, BulletEffectSparks_ParticleEmitter.Rate = false, 0
        BulletEffectSparks_ParticleEmitter.Color, BulletEffectSparks_ParticleEmitter.LightEmission = arg26, 1
        local range = NumberRange.new(0.07, 0.16)
        local range_1 = NumberRange.new(7, 14)
        BulletEffectSparks_ParticleEmitter.Lifetime = range
        BulletEffectSparks_ParticleEmitter.Speed = range_1
        local vec2 = Vector2.new(30, 30)
        BulletEffectSparks_ParticleEmitter.Drag = 8
        BulletEffectSparks_ParticleEmitter.SpreadAngle = vec2
        BulletEffectSparks_ParticleEmitter.EmissionDirection = Enum.NormalId.Front
        local v96 = NumberSequence.new(0.16, 0)
        local sequence_1 = NumberSequence.new(0, 1)
        BulletEffectSparks_ParticleEmitter.Size = v96
        BulletEffectSparks_ParticleEmitter.Transparency = sequence_1
        BulletEffectSparks_ParticleEmitter.Parent = v95
        v96 = if LocalPlayer ~= nil then if arg20:GetAttribute("OwnerCharacter") ~= LocalPlayer.Name then false else true else false
        local v94 = if not _G.Reduce_Lag then v43.sparks else 2
        local v97

        if v96 or type(v94) ~= "number" or v94 <= 1 then
            v97 = v94
        else
            local v98 = _G.CrowdParticleScale or 1
            v97 = if v98 >= 1 then v94 else math.max(1, (math.floor(v94 * v98 + 0.5)))
        end

        BulletEffectSparks_ParticleEmitter:Emit(v97)

        if
            v43.style == "mist"
            or v43.style == "pumpkin"
            or v43.style == "hearth"
            or v43.style == "blood"
        then
            v96 = Instance.new("ParticleEmitter")
            v96.Name = "HalloweenMuzzleAccent"
            v96.Texture = if v43.style ~= "mist" then "rbxasset://textures/particles/sparkles_main.dds" else "rbxasset://textures/particles/smoke_main.dds"
            v96.Enabled, v96.Rate = false, 0
            v96.Color = arg26
            v96.LightEmission = 0.8
            v96.Lifetime = NumberRange.new(0.12, 0.22)
            v96.Speed = NumberRange.new(1.5, 4)
            local vec2_1 = Vector2.new(180, 180)
            v96.Drag = 10
            v96.SpreadAngle = vec2_1
            v96.Size = NumberSequence.new(0.12, 0)
            v96.Transparency = NumberSequence.new(0.2, 1)
            v96.Parent = v95
            v96:Emit(if not _G.Reduce_Lag then 2 else 1)
        end

        TweenService:Create(
            BulletEffectMuzzle_Part,
            TweenInfo.new(0.13, Enum.EasingStyle.Quad),
            { Size = Vector3.new(0.4, 0.4, 0.4), Transparency = 1 }
        ):Play()
        game.Debris:AddItem(BulletEffectMuzzle_Part, 0.3)
    end

    return v47
end

local t_12 = {}

local function clearShootAnimations() -- line: 395
    -- upvalues:
    --  [1] t_12 (copy)
    --  [2] v12 (ref)
    --  [3] v13 (ref)
    --  [4] v10 (ref)
    --  [5] v11 (ref)

    for _, val_8 in t_12 do
        val_8:Disconnect()
    end

    table.clear(t_12)

    if v12 then
        v12:Stop(0)
        v12:Destroy()
    end

    if v13 then
        v13:Stop(0)
        v13:Destroy()
    end

    v12, v13 = nil, nil
    v10, v11 = nil, nil
end

if LocalPlayer then
    LocalPlayer.CharacterRemoving:Connect(clearShootAnimations)
end

local function PlayShootAnimation(arg38) -- line: 405
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] v10 (ref)
    --  [3] v11 (ref)
    --  [4] clearShootAnimations (copy)
    --  [5] ReplicatedStorage (copy)
    --  [6] v12 (ref)
    --  [7] v13 (ref)
    --  [8] t_12 (copy)
    --  [9] t (copy)

    local Character = LocalPlayer.Character
    local v102 = Character

    if v102 then
        v102 = Character:FindFirstChildOfClass("Humanoid")
    end

    local v103 = v102

    if v103 then
        v103 = v102:FindFirstChildOfClass("Animator")
    end

    if
        not v103
        or v102.Health <= 0
        or not arg38
        or not arg38.Parent
        or not arg38.Parent:IsA("Tool")
        or arg38.Parent.Parent ~= Character
    then
        return
    end

    if v10 ~= Character or v11 ~= v103 then
        clearShootAnimations()
        local v104 = ReplicatedStorage:FindFirstChild("Animations")
        local v105 = v104

        if v105 then
            v105 = v104:FindFirstChild("GunCombat")
        end

        v104 = v105

        if v104 then
            v104 = v105:FindFirstChild("Shoot")
        end

        local v106 = v105

        if v106 then
            v106 = v105:FindFirstChild("AimShoot")
        end

        if not v104 or not v106 then
            return
        end

        v12 = v103:LoadAnimation(v104)
        v13 = v103:LoadAnimation(v106)
        v10 = Character
        v11 = v103
        table.insert(t_12, v102.Died:Connect(clearShootAnimations))
        table.insert(t_12, Character.ChildRemoved:Connect(function(child: Instance) -- line: 422
            -- upvalues:
            --  [1] clearShootAnimations (ref)

            if child:IsA("Tool") then
                clearShootAnimations()
            end
        end))
    end

    if _G.Aimed or table.find(t, arg38.Parent.Name) then
        v13:Play()

        return
    end

    v12:Play()
end

shared.PlayerShot = PlayShootAnimation
local t_13 = {
    GetCanShoot = require(script.CanShoot),
    GetAim = function(arg40) --[[ GetAim ]] -- line: 437
        -- upvalues:
        --  [1] ReplicatedStorage (copy)
        --  [2] LocalPlayer (copy)
        --  [3] CurrentCamera (copy)
        --  [4] mouse (copy)

        local v109 = RaycastParams.new()
        v109.FilterDescendantsInstances = {
            LocalPlayer.Character,
            unpack(require(ReplicatedStorage.MainModule).Ignored)
        }
        v109.FilterType = Enum.RaycastFilterType.Exclude
        v109.IgnoreWater = true
        local v110, v111

        if
            _G.MobileShiftLock
            or _G.ControllerShiftLock
            or _G.MobileMouseAim
            or (if not _G.PCShiftLocked then LocalPlayer.Character and LocalPlayer.Character:FindFirstChild(
                "[Orbed Sniper]"
            ) and not (LocalPlayer.Character["[Orbed Sniper]"]:GetAttribute("Scoped") ~= true) else game:GetService(
                "UserInputService"
            ).TouchEnabled or LocalPlayer.Character and LocalPlayer.Character:FindFirstChild(
                "[Orbed Sniper]"
            ) and not (LocalPlayer.Character["[Orbed Sniper]"]:GetAttribute("Scoped") ~= true))
        then
            v110 = CurrentCamera.CFrame.Position
            v111 = CurrentCamera.CFrame.LookVector
        else
            local ray = CurrentCamera:ScreenPointToRay(mouse.X, mouse.Y)
            v110 = ray.Origin
            v111 = ray.Direction
        end

        local raycastResult = workspace:Raycast(v110, v111 * 2000, v109)
        v109 = raycastResult and raycastResult.Position or v110 + v111 * 2000

        return (v109 - arg40).Unit, (v109 - arg40).Magnitude
    end,
    Trace = function(arg51) --[[ Trace ]] -- line: 573
        -- upvalues:
        --  [1] ReplicatedStorage (copy)

        local Handle = arg51.Handle
        local v130 = arg51.AimPosition
        local AimLockPart = arg51.AimLockPart
        local v131 = arg51.Range or 200
        local v132 = arg51.ForcedOrigin
        local Shooter = arg51.Shooter

        if not v132 then
            v132 = Handle

            if v132 then
                v132 = Handle:FindFirstChild("Muzzle")

                if v132 then
                    v132 = Handle.Muzzle.WorldPosition
                end
            end
        end

        if typeof(v132) ~= "Vector3" or typeof(v130) ~= "Vector3" then
            return v132, nil, nil
        end

        if AimLockPart and AimLockPart:IsA("BasePart") and AimLockPart.Parent then
            return AimLockPart.Position, AimLockPart, Vector3.new(0, 1, 0)
        end

        if arg51.Hit then
            return arg51.AimPosition, arg51.Hit, arg51.Normal
        end

        local v133 = v130 - v132
        v130 = v133.Magnitude > 0.001 and v133.Unit or Handle and Handle.CFrame.LookVector or Vector3.new(0, 0, -1)
        local raycastParams = RaycastParams.new()
        raycastParams.FilterDescendantsInstances = {
            Shooter,
            unpack(require(ReplicatedStorage.MainModule).Ignored)
        }
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude
        raycastParams.IgnoreWater = true
        local raycastResult_1 = workspace:Raycast(v132, v130 * v131, raycastParams)

        if raycastResult_1 then
            return raycastResult_1.Position, raycastResult_1.Instance, raycastResult_1.Normal
        end

        return v132 + v130 * v131, nil, nil
    end
}
local t_15 = {}
local t_16 = setmetatable({}, { __mode = "k" })
local t_17 = setmetatable({}, { __mode = "k" })
local v113 = 0
local v114 = 0

local _ = function(arg41) --[[ otherShotAllowed ]] -- line: 473
    -- upvalues:
    --  [1] v113 (ref)
    --  [2] v114 (ref)
    --  [3] t_17 (copy)

    local clockTime_2 = os.clock()

    if clockTime_2 - v113 >= 0.1 then
        v113, v114 = clockTime_2, 0
    end

    if v114 >= 18 then
        return false
    end

    if arg41 then
        local v115 = t_17[arg41]

        if not v115 or clockTime_2 - v115.start >= 0.05 then
            v115 = { start = clockTime_2, count = 0 }
            t_17[arg41] = v115
        end

        if v115.count >= 4 then
            return false
        end

        v115.count += 1
    end

    v114 += 1

    return true
end

local t_19 = {}
local v116 = nil
local v117 = 0

local function tracerHost() -- line: 495
    -- upvalues:
    --  [1] v116 (ref)
    --  [2] t_19 (copy)
    --  [3] v117 (ref)

    if v116 and v116.Parent then
        return v116
    end

    table.clear(t_19)
    v117 = 0
    local Part_1 = Instance.new("Part")
    Part_1.Name = "BULLET_RAYS"
    Part_1.Anchored, Part_1.CanCollide, Part_1.CanQuery, Part_1.CanTouch = true, false, false, false
    Part_1.Transparency, Part_1.Size, Part_1.CFrame = 1, Vector3.new(1, 1, 1), CFrame.identity
    Part_1.Parent = workspace:FindFirstChild("Ignored") or workspace
    v116 = Part_1

    return Part_1
end

local Color_2 = ReplicatedStorage.GunBeam.Color

local _ = function(arg42, arg43, arg44, arg45) --[[ pooledTracer ]] -- line: 507
    -- upvalues:
    --  [1] tracerHost (copy)
    --  [2] t_19 (copy)
    --  [3] v117 (ref)
    --  [4] ReplicatedStorage (copy)
    --  [5] Color_2 (copy)
    --  [6] v116 (ref)

    local v119 = tracerHost()
    local v120 = table.remove(t_19)

    if not v120 then
        if v117 >= 64 then
            return false
        end

        local Attachment_5 = Instance.new("Attachment")
        local Attachment_6 = Instance.new("Attachment")
        local v121 = ReplicatedStorage.GunBeam:Clone()
        Attachment_5.WorldPosition = arg42
        Attachment_6.WorldPosition = arg43
        v121.Name = "PooledGunBeam"
        v121.Attachment0 = Attachment_5
        v121.Attachment1 = Attachment_6
        Attachment_5.Parent = v119
        Attachment_6.Parent = v119
        v121.Parent = v119
        v120 = { a = Attachment_5, b = Attachment_6, beam = v121 }
    end

    v117 += 1
    v120.a.WorldPosition, v120.b.WorldPosition = arg42, arg43
    local Beam_2 = v120.beam
    Beam_2.Color = arg44 and ColorSequence.new(arg44) or Color_2
    v120.beam.Enabled = true
    task.delay(arg45, function() -- line: 524
        -- upvalues:
        --  [1] v116 (ref)
        --  [2] v119 (copy)
        --  [3] v117 (ref)
        --  [4] v120 (ref)
        --  [5] t_19 (ref)

        if v116 ~= v119 then
            return
        end

        v117 -= 1

        if v120.beam.Parent == v119 then
            v120.beam.Enabled = false
            table.insert(t_19, v120)
        end
    end)

    return true
end

local t_21 = setmetatable({}, { __mode = "k" })
setmetatable({}, { __mode = "k" })

local _ = function(arg46, arg47, arg48) --[[ muzzleImageFlash ]] -- line: 537
    -- upvalues:
    --  [1] t_21 (copy)
    --  [2] TweenService (copy)

    if arg47 == "[Quested Rifle]" then
        return false
    end

    local ShootBBGUI = arg46:FindFirstChild("ShootBBGUI")
    local v123 = ShootBBGUI

    if v123 then
        v123 = ShootBBGUI:FindFirstChild("Shoot")
    end

    if not v123 then
        return false
    end

    local clockTime_3 = os.clock()

    if not arg48 and clockTime_3 - (t_21[arg46] or -1) < 0.1 then
        return true
    end

    t_21[arg46] = clockTime_3
    task.spawn(function() -- line: 545
        -- upvalues:
        --  [1] v123 (copy)
        --  [2] TweenService (ref)
        --  [3] t_21 (ref)
        --  [4] arg46 (copy)
        --  [5] clockTime_3 (copy)

        v123.Size = UDim2.new(0, 0, 0, 0)
        v123.ImageTransparency = 1
        v123.Visible = true
        TweenService:Create(
            v123,
            TweenInfo.new(0.4, Enum.EasingStyle.Bounce, Enum.EasingDirection.In),
            { Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 0.4 }
        ):Play()
        task.wait(0.4)
        TweenService:Create(
            v123,
            TweenInfo.new(0.2, Enum.EasingStyle.Bounce, Enum.EasingDirection.In),
            { Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 1 }
        ):Play()
        task.wait(0.2)

        if t_21[arg46] == clockTime_3 then
            v123.Visible = false
        end
    end)

    return true
end

local v129 = 0

local function playShotSound(arg49, arg50) -- line: 559
    -- upvalues:
    --  [1] t_15 (copy)
    --  [2] v129 (ref)
    --  [3] GunSoundPlay_m (copy)

    if
        typeof(arg49) ~= "Instance"
        or not arg49.Parent
        or not arg49:FindFirstChild("ShootSound")
        or t_15[arg49]
    then
        return
    end

    if not arg50 then
        if v129 >= 10 then
            return
        end

        v129 += 1
        task.delay(1.5, function() -- line: 564
            -- upvalues:
            --  [1] v129 (ref)

            v129 -= 1
        end)
    end

    task.spawn(GunSoundPlay_m.SoundPlay, arg49, true)
    t_15[arg49] = true
    task.delay(0.05, function() -- line: 568
        -- upvalues:
        --  [1] t_15 (ref)
        --  [2] arg49 (copy)

        t_15[arg49] = nil
    end)
end

local t_26 = setmetatable({}, { __mode = "k" })
local v135 = 0

function t_13.Shoot(arg52) -- line: 612
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] playShotSound (copy)
    --  [3] getBulletEffectsParent (copy)
    --  [4] BulletColorCatalog_m (copy)
    --  [5] t_13 (copy)
    --  [6] ReplicatedStorage (copy)
    --  [7] t_26 (copy)
    --  [8] WinterImpacts_m (copy)
    --  [9] shotEffects (copy)
    --  [10] bulletEffect (copy)
    --  [11] t_16 (copy)
    --  [12] applyBulletColor (copy)
    --  [13] activateGunBeamEffects (copy)
    --  [14] v135 (ref)
    --  [15] TweenService (copy)
    --  [16] SniperEffects_m (copy)
    --  [17] LaserRifleEffects_m (copy)
    --  [18] t_7 (copy)
    --  [19] serverTimestamp (copy)
    --  [20] PlayShootAnimation (copy)

    local Shooter_1 = arg52.Shooter
    local Handle_1 = arg52.Handle
    local v136 = arg52.Replay == true
    local v137 = v136 or (if LocalPlayer == nil then false else Shooter_1 == LocalPlayer.Character)

    if v137 then
        playShotSound(Handle_1, true)
    end

    local v138 = arg52.ReplayEffectsParent or getBulletEffectsParent()
    local v139 = arg52.WeaponName or Handle_1 and Handle_1.Parent and Handle_1.Parent.Name
    local v140 = arg52.BeamColor
    local v141 = Handle_1
    local AimPosition = arg52.AimPosition

    if v141 then
        v141 = Handle_1.Parent

        if v141 then
            v141 = Handle_1.Parent:GetAttribute("HalloweenBeamColor")
        end
    end

    if not v136 and typeof(v141) == "Color3" then
        v140 = v141
    end

    v141 = v136 and arg52.RecordedColor or not v136 and Handle_1 and Handle_1.Parent and BulletColorCatalog_m.GetColor(
        Shooter_1,
        v139
    )

    if v141 then
        v140 = v141
    end

    local v142 = v136 and arg52.RecordedEffect or not v136 and (Handle_1 and Handle_1.Parent and BulletColorCatalog_m.ToolEffect(
        Handle_1.Parent
    ) or BulletColorCatalog_m.GetEffect(Shooter_1))

    if not BulletColorCatalog_m.Effects[v142] then
        v142 = nil
    end

    local v143 = if v142 == nil then false else BulletColorCatalog_m.Effects[v142].style == "snow"

    if v143 then
        v142 = nil
    end

    local IsReflecting = arg52.IsReflecting
    local v144 = arg52.AimLockPart
    local v145 = arg52.Range or 200
    local SkinName = nil
    local Hit = arg52.Hit

    if Handle_1 then
        SkinName = Handle_1:GetAttribute("SkinName")
    end

    local v147 = v145
    local v148

    if not v136 and not arg52.Precomputed then
        local v149
        v148, v149 = t_13.GetAim(Handle_1.Position)
        v147 = v149
    end

    v148 = arg52.ForcedOrigin or Handle_1.Muzzle.WorldPosition
    local Unit = (AimPosition - v148).Unit
    local v150, v151, v152

    if arg52.Precomputed then
        v150 = arg52.HitInstance
        v151 = arg52.HitPosition
        v152 = arg52.HitNormal
    elseif v144 and v144:IsA("BasePart") and v144.Parent then
        v150 = v144
        v151 = v144.Position
        v152 = Vector3.new(0, 1, 0)
    elseif Hit then
        v150 = arg52.Hit
        v151 = arg52.AimPosition
        v152 = arg52.Normal
    else
        local raycastParams_1 = RaycastParams.new()
        raycastParams_1.FilterDescendantsInstances = {
            Shooter_1,
            unpack(require(ReplicatedStorage.MainModule).Ignored)
        }
        raycastParams_1.FilterType = Enum.RaycastFilterType.Exclude
        raycastParams_1.IgnoreWater = true
        local raycastResult_2 = workspace:Raycast(v148, Unit * v145, raycastParams_1)

        if raycastResult_2 then
            v150 = raycastResult_2.Instance
            v151 = raycastResult_2.Position
            v152 = raycastResult_2.Normal
        else
            v151 = v148 + Unit * math.min(v147 or v145, v145)
            v150 = nil
            v152 = nil
        end
    end

    if v137 and not v136 and v150 and _G.PredictHit then
        local Model = v150:FindFirstAncestorOfClass("Model")
        v147 = Model

        if v147 then
            v147 = if Model ~= Shooter_1 then Model:FindFirstChildOfClass("Humanoid") else false
        end

        v145 = v147

        if v145 then
            v145 = Model:FindFirstChild("BodyEffects")
        end

        v144 = v145

        if v144 then
            v144 = v145:FindFirstChild("K.O")
        end

        if
            v147
            and v147.Health > 0
            and (if not v144 then not Model:FindFirstChildOfClass("ForceField") else not v144.Value and not Model:FindFirstChildOfClass(
                "ForceField"
            ))
        then
            _G.PredictHit()
        end
    end

    if not v136 and v150 and v150.Name == "SVJCollider" then
        local SVJCarRemote = ReplicatedStorage:FindFirstChild("SVJCarRemote")

        if SVJCarRemote then
            SVJCarRemote:FireServer("Deflect", v150)
        end
    end

    local CurrentCamera_1 = workspace.CurrentCamera
    local v154 = false
    local v155, v156

    if not v137 and Handle_1 and CurrentCamera_1 and (_G.ClientFPS or 60) < 45 then
        v155 = (CurrentCamera_1.CFrame.Position - v148).Magnitude > 200
        v156 = false
        local clockTime_4 = os.clock()

        if clockTime_4 - (t_26[Handle_1] or -1) < 0.05 then
            v156 = true
        else
            t_26[Handle_1] = clockTime_4
        end

        v154 = v155 or v156
    end

    v155 = nil
    v156 = nil

    if not v143 and not v142 and Handle_1 then
        local v157 = WinterImpacts_m.Mix
        local v158
        v157, v158 = v157(Handle_1, v139, SkinName)
        v155 = v157
        v156 = v158
    end

    if v155 then
        v140 = v155
        v141 = nil

        if not v154 then
            WinterImpacts_m.Shards(v151, v152, v155, v156)
        end
    end

    local v160

    if v143 and not v154 then
        v160 = WinterImpacts_m.Frost
        v160(v150, v151, v152)
    end

    local v160 = nil
    local v161 = nil

    if Handle_1 and not v154 and not v142 then
        v156 = Handle_1.Parent
        local v163, v164 = shotEffects(SkinName, v139)
        v160 = v163
        v161 = v164

        if Handle_1.Parent ~= v156 or not v156 then
            return
        end
    end

    local v165 = "Part"
    local v166 = Instance.new(v165)
    local v167 = "OwnerCharacter"
    v166:SetAttribute(v167, Shooter_1.Name)
    v166.Name = "BULLET_RAYS"
    v166.Anchored = true
    v166.CanCollide = false
    v166.Size = Vector3.new(0, 0, 0)
    v166.Transparency = 1
    v167 = v166
    game.Debris:AddItem(v167, 1)
    v165 = v148
    v167 = v151
    v166.CFrame = CFrame.new(v165, v167)
    v166.Material = Enum.Material.SmoothPlastic

    if v141 then
        v167 = "BulletColorOverride"
        v166:SetAttribute(v167, true)
    end

    v166.Parent = v138
    v165 = "Attachment"
    local v168 = Instance.new(v165)
    v168.Position = Vector3.new(0, 0, 0)
    v168.Parent = v166
    v165 = "Attachment"
    v137 = Instance.new(v165)
    v165 = (v151 - v148).magnitude
    v167 = 0
    local v169 = -v165
    v165 = Vector3.new(v167, 0, v169)
    v137.Position = v165
    v137.Parent = v166
    v165 = false
    local v167 = nil
    local v170

    if v142 and not v154 then
        v165 = true
        v170 = bulletEffect(
            v166,
            v168,
            v137,
            Handle_1,
            v142,
            IsReflecting,
            BulletColorCatalog_m.ShotColors(BulletColorCatalog_m.Effects[v142]),
            v138
        )
    elseif Handle_1 and v154 then
        v170 = ReplicatedStorage.GunBeam:Clone()
        v170.Color = v140 and ColorSequence.new(v140) or v170.Color
    elseif Handle_1 then
        local v171 = if v139 ~= "[Revolver]" or not SkinName then false else string.find(
            string.lower(SkinName),
            "golden age",
            1,
            true
        ) ~= nil

        if if not SkinName then v161 else SkinName ~= "" or v161 then
            local _ = if SkinName ~= "" then SkinName or v139 else v139 or SkinName or v139

            if v161 then
                if not IsReflecting then
                    t_16[Handle_1] = os.clock()
                    local v174

                    if v161:FindFirstChild("Muzzle") then
                        v174 = Handle_1.Parent:FindFirstChild("Default") and Handle_1.Parent.Default:FindFirstChild(
                            "Mesh"
                        ) and Handle_1.Parent.Default.Mesh:FindFirstChild("Muzzle") or Handle_1:FindFirstChild(
                            "Muzzle"
                        )

                        if v174 then
                            local v175, v176

                            if v161.Muzzle:FindFirstChild("Different_GunMuzzle") then
                                v175 = v139

                                if v175 then
                                    v175 = v161.Muzzle.Different_GunMuzzle:FindFirstChild(v139)
                                end

                                v176 = v175
                            else
                                v176 = v161.Muzzle
                            end

                            v175 = pairs
                            local v177 = v176 and v176:GetChildren() or {}

                            for _, val_9 in v175(v177) do
                                if val_9:IsA("ParticleEmitter") then
                                    local v178 = val_9:GetAttribute("EmitCount") or 1
                                    local v179 = val_9:Clone()
                                    applyBulletColor(v179, v140)
                                    v179.Parent = v174
                                    v179:Emit(v178)
                                    task.delay(v179.Lifetime.Max, function() -- line: 812
                                        -- upvalues:
                                        --  [1] v179 (copy)

                                        v179:Destroy()
                                    end)
                                end
                            end
                        end
                    else
                        v174 = {}

                        for _, child_1 in v161:GetChildren() do
                            if child_1:IsA("ParticleEmitter") then
                                table.insert(v174, child_1)
                            end
                        end

                        if #v174 > 0 then
                            local v180 = v174[math.random(#v174)]:Clone()
                            applyBulletColor(v180, v140)
                            v180.Parent = v168
                            v180:Emit((math.min(v180.Rate, 25)))
                        end
                    end
                end

                v165 = true
            end

            if v160 and v160:FindFirstChild("GunBeam") then
                if v160.GunBeam:IsA("BasePart") then
                    v170 = { Parent = nil, Attachment0 = nil, Attachment1 = nil }

                    if v171 then
                        v167 = v160.GunBeam:Clone()
                    elseif v160.GunBeam:FindFirstChild("Different_GunBeam") then
                        local v181 = v139

                        if v181 then
                            v181 = v160.GunBeam.Different_GunBeam:FindFirstChild(v139)
                        end

                        local v182 = v181

                        if v182 then
                            v182 = v181:FindFirstChild("GunBeam")
                        end

                        if v182 then
                            if v182:IsA("BasePart") then
                                v167 = v182:Clone()
                            else
                                v170 = v182:Clone()
                            end
                        else
                            v170 = ReplicatedStorage.GunBeam:Clone()
                            v170.Color = v140 and ColorSequence.new(v140) or v170.Color
                        end
                    else
                        v167 = v160.GunBeam:Clone()
                    end
                else
                    v170 = v160.GunBeam:Clone()
                end
            else
                v170 = ReplicatedStorage.GunBeam:Clone()
                v170.Color = v140 and ColorSequence.new(v140) or v170.Color
            end
        else
            v170 = ReplicatedStorage.GunBeam:Clone()
            v170.Color = v140 and ColorSequence.new(v140) or v170.Color
        end
    else
        v170 = nil
    end

    if v140 and not v142 then
        local gradient_1 = ColorSequence.new(v140)

        if
            v170
            and typeof(v170) == "Instance"
            and (v170:IsA("Beam") or v170:IsA("Trail") or v170:IsA("ParticleEmitter"))
        then
            v170.Color = gradient_1
        end

        if v167 then
            if v167:IsA("BasePart") then
                v167.Color = v140
            end

            for _, val_10 in ipairs(v167:GetDescendants()) do
                if val_10:IsA("Beam") or val_10:IsA("Trail") or val_10:IsA("ParticleEmitter") then
                    val_10.Color = gradient_1
                elseif val_10:IsA("PointLight") or val_10:IsA("SpotLight") or val_10:IsA(
                    "SurfaceLight"
                ) then
                    val_10.Color = v140
                elseif val_10:IsA("BasePart") then
                    val_10.Color = v140
                end
            end
        end
    end

    task.spawn(function() -- line: 891
        -- upvalues:
        --  [1] v167 (ref)
        --  [2] v151 (ref)
        --  [3] v148 (copy)
        --  [4] Shooter_1 (copy)
        --  [5] v138 (copy)
        --  [6] activateGunBeamEffects (ref)
        --  [7] v135 (ref)
        --  [8] v140 (ref)
        --  [9] TweenService (ref)
        --  [10] v150 (ref)
        --  [11] v152 (ref)
        --  [12] v160 (ref)
        --  [13] applyBulletColor (ref)
        --  [14] v136 (copy)
        --  [15] Handle_1 (copy)
        --  [16] v139 (copy)
        --  [17] v165 (ref)
        --  [18] v166 (copy)

        if v167 then
            local v187 = (v151 - v148).magnitude
            local v188 = v187 / 725
            v167.Anchored = true
            v167.CanCollide = false
            v167.CanQuery = false
            v167.CFrame = CFrame.new(v148, v151)
            local v191 = v167.CFrame * CFrame.new(0, 0, -v187)
            v167:SetAttribute("OwnerCharacter", Shooter_1.Name)
            v167.Parent = v138
            activateGunBeamEffects(v167, true)
            v187 = 0

            for _, descendant_2 in v167:GetDescendants() do
                if descendant_2:IsA("ParticleEmitter") then
                    v187 = math.max(v187, descendant_2.Lifetime.Max)
                elseif descendant_2:IsA("Trail") then
                    v187 = math.max(v187, descendant_2.Lifetime)
                end
            end

            v135 += 1
            task.delay(v188 + math.clamp(v187 + 0.2, 0.3, 5), function() -- line: 909
                -- upvalues:
                --  [1] v135 (ref)
                --  [2] v167 (ref)

                v135 -= 1

                if v167 then
                    v167:Destroy()
                    v167 = nil
                end
            end)

            if v167:GetAttribute("SpecialEffects") then
                for _, val_11 in pairs(v167:GetDescendants()) do
                    if not v140 and val_11:IsA("Trail") and val_11:GetAttribute("ColorRandom") then
                        v187 = val_11:GetAttribute("ColorRandom")

                        if typeof(v187) == "Color3" then
                            val_11.Color = ColorSequence.new(v187)
                        elseif type(v187) == "table" and #v187 > 0 then
                            local t_28 = {}

                            for key_16, val_12 in ipairs(v187) do
                                table.insert(
                                    t_28,
                                    ColorSequenceKeypoint.new((key_16 - 1) / (#v187 - 1), val_12)
                                )
                            end

                            val_11.Color = ColorSequence.new(t_28)
                        end
                    end
                end
            end

            local v193 = TweenService
            local v194 = v167
            local tweenInfo_3 = TweenInfo.new(0.05, Enum.EasingStyle.Linear)
            local v196 = v193:Create(
                v194,
                tweenInfo_3,
                { CFrame = v167.CFrame * CFrame.new(0, 0, -0.1) }
            )
            v196:Play()
            task.wait(0.05)

            if v196.PlaybackState ~= Enum.PlaybackState.Completed then
                v196:Pause()
            end

            local v197 = nil

            if if not _G.Reduce_Lag then v167:GetAttribute("LOWGFX") else not v167:GetAttribute(
                "NoSlow"
            ) or v167:GetAttribute("LOWGFX") then
                v167.CFrame = v191
            else
                v197 = TweenService:Create(
                    v167,
                    TweenInfo.new(v188, Enum.EasingStyle.Linear),
                    { CFrame = v191 }
                )
                v197:Play()
                task.wait(v188)
            end

            if
                v167:FindFirstChild("Impact")
                and v150
                and v152
                and v150.Parent
                and not v150.Parent:FindFirstChild("Humanoid")
            then
                if v197 and v197.PlaybackState ~= Enum.PlaybackState.Completed then
                    task.wait(0.05)
                end

                if not v167:FindFirstChild("NoNormal") then
                    v167.CFrame = CFrame.new(v151, v151 - v152)
                end

                for _, val_13 in pairs(v167.Impact:GetChildren()) do
                    if val_13:IsA("ParticleEmitter") then
                        val_13:Emit(val_13:GetAttribute("EmitCount") or 1)
                    end
                end
            else
                for _, val_14 in pairs(v167:GetChildren()) do
                    if val_14:IsA("BasePart") then
                        val_14.Transparency = 1
                    end
                end
            end

            if v167 then
                for _, val_15 in pairs(v167:GetDescendants()) do
                    if val_15:IsA("ParticleEmitter") then
                        val_15.Enabled = false
                    end
                end
            end
        else
            local v204 = v150
            local isDescendant = v150:IsDescendantOf(workspace.MAP)

            if v204 and isDescendant and v160 and v160:FindFirstChild("Impact") then
                local v208 = v160.Impact:Clone()
                applyBulletColor(v208, v140)
                v208:SetAttribute("OwnerCharacter", Shooter_1.Name)
                v208.Parent = v136 and v138 or workspace.Ignored
                v208:PivotTo(
                    CFrame.new(v151, v151 + v152 * 5) * CFrame.Angles(-1.5707963267948966, 0, 0)
                )

                for _, val_16 in pairs(v208:GetDescendants()) do
                    if val_16:IsA("ParticleEmitter") then
                        val_16:Emit(val_16:GetAttribute("EmitCount") or 1)
                    end
                end

                task.delay(1.5, function() -- line: 989
                    -- upvalues:
                    --  [1] v208 (ref)

                    v208:Destroy()
                    v208 = nil
                end)
            end
        end

        local ShootBBGUI_1 = Handle_1:FindFirstChild("ShootBBGUI")
        local v213 = false

        if v139 ~= "[Quested Rifle]" then
            v213 = ShootBBGUI_1

            if v213 then
                v213 = not v165

                if v213 then
                    v213 = ShootBBGUI_1:FindFirstChild("Shoot")
                end
            end
        end

        if v213 then
            v213.Size = UDim2.new(0, 0, 0, 0)
            v213.ImageTransparency = 1
            v213.Visible = true
            TweenService:Create(
                v213,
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
            wait(0.4)
            v166:Destroy()
            TweenService:Create(
                v213,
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
            v213.Visible = false
        end
    end)
    v170.Attachment0 = v168
    v170.Attachment1 = v137

    if
        not v142
        and Handle_1
        and Handle_1.Parent
        and v139 == "[Orbed Sniper]"
        and typeof(v170) == "Instance"
    then
        SniperEffects_m(
            v170,
            v166,
            Handle_1,
            v148,
            v151,
            v150,
            v141
        )
    end

    if
        not v142
        and Handle_1
        and Handle_1.Parent
        and v139 == "[Quested Rifle]"
        and typeof(v170) == "Instance"
    then
        LaserRifleEffects_m(
            v170,
            v166,
            Handle_1,
            v148,
            v151,
            v150,
            v141
        )
    end

    if v141 and not v142 then
        applyBulletColor(v166, v141)
        applyBulletColor(v167, v141)

        if typeof(v170) == "Instance" then
            applyBulletColor(v170, v141)
        end
    end

    v170.Name = "NewGunBeam"
    v170.Parent = v166

    if v143 and typeof(v170) == "Instance" and v170:IsA("Beam") then
        task.spawn(function() -- line: 174
            -- upvalues:
            --  [1] v170 (copy)
            --  [2] t_7 (ref)

            local clockTime_5 = os.clock()

            while true do
                if not v170.Parent then
                    break
                end

                local v216 = (os.clock() - clockTime_5) * 4
                local floorValue_4 = math.floor(v216)
                local v217 = v216 - floorValue_4
                local v218 = t_7[floorValue_4 % 3 + 1]
                local v219 = t_7[(floorValue_4 + 1) % 3 + 1]
                local v220 = t_7[(floorValue_4 + 2) % 3 + 1]
                v170.Color = ColorSequence.new(
                    {
                        ColorSequenceKeypoint.new(0, v218:Lerp(v219, v217)),
                        ColorSequenceKeypoint.new(0.5, v219:Lerp(v220, v217)),
                        ColorSequenceKeypoint.new(1, v220:Lerp(v218, v217))
                    }
                )
                task.wait(0.04)
            end
        end)
    end

    if
        not v136
        and Shooter_1 == LocalPlayer.Character
        and workspace:GetServerTimeNow() - serverTimestamp > 0.95
    then
        PlayShootAnimation(Handle_1)
    end

    if game.Lighting:GetAttribute("printhits") then
        local v224 = v150
        local g_print = print

        if v224 then
            v224 = v150:GetFullName()
        end

        g_print(v224)
    end

    return v151, v150, v152
end

return t_13
