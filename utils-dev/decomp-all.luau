local numb = 0
local seen = {}
local dumped = {}

local function dump(obj)
    if seen[obj] then return end
    seen[obj] = true
    if (obj.ClassName == "LocalScript" or obj.ClassName == "ModuleScript") and
       not obj:IsDescendantOf(game:GetService("CorePackages")) and
       not obj:IsDescendantOf(game:GetService("CoreGui")) then
        if dumped[obj.Name] then return end
        dumped[obj.Name] = true

        numb += 1
        local ok, src = pcall(decompile, obj) 
        if ok and type(src) == "string" then
            pcall(writefile, "MAKERSCRIPT/".. obj:GetFullName() .. "_" .. numb ..".lua", src) --invalid argument #1 to 'writefile' (path is invalid, outside the workspace, or uses a blocked extension) name module by adonis
            print("done", obj:GetFullName())
        else
            warn("skip", obj:GetFullName())
        end
    end
end

for _, obj in ipairs(game:GetDescendants()) do dump(obj) end
-- for _, obj in ipairs(getnilinstances()) do dump(obj) end

print(numb)
