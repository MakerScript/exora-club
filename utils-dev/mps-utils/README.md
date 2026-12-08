# mps-utils

search for remote mousePos in copies of da hood's. no gui, just a module

## Use

```lua
local Utils = loadstring(game:HttpGet("https://raw.githubusercontent.com/MakerScript/exora-club/dev/utils-dev/mps-utils/mps-utils.bundle.luau"))()
Utils.start({ verbose = true })
print(Utils.detect.summary())
Utils.stop()
```

## Example

```lua
local ch = Utils.find({ listen = 3 })
if ch then
	print(ch.path, ch.method, ch.key)
	Utils.detect.fire(Vector3.new(0, 0, 0))
end
```

## does not interfere with other scripts

`require` does not hook anything. hooks appear only after `start()`,
they are removed after `stop({hard = true })'
