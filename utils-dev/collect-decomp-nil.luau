local numb = 0
for _, k in ipairs(getnilinstances()) do
    if k.ClassName == "LocalScript" or k.ClassName == "ModuleScript" then
        numb += 1
        writefile("MAKERSCRIPT/".. k:GetFullName() .. "_" .. numb ..".lua", decompile(k))
        print("done")
    end
end
