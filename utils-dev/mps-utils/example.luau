--!nocheck
local Utils = loadstring(game:HttpGet("https://raw.githubusercontent.com/MakerScript/exora-club/dev/utils-dev/mps-utils/mps-utils.bundle.luau"))()

Utils.start({ verbose = true })
print(Utils.detect.summary())

local ch = Utils.find({ listen = 3 })
if ch then
	print("channel:", ch.path, ch.method, ch.key, ch.vectorArg)
	Utils.detect.fire(Vector3.new(0, 0, 0))
end

Utils.stop()
