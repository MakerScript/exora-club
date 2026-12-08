# mps-utils

поиск канала MousePos в hood-играх. без интерфейса, только модуль.

## использовать

```lua
local Utils = loadstring(game:HttpGet("https://raw.githubusercontent.com/MakerScript/exora-club/dev/utils-dev/mps-utils/mps-utils.bundle.luau"))()
Utils.start({ verbose = true })
print(Utils.detect.summary())
Utils.stop()
```

## пример

```lua
local ch = Utils.find({ listen = 3 })
if ch then
	print(ch.path, ch.method, ch.key)
	Utils.detect.fire(Vector3.new(0, 0, 0))
end
```

## не мешает другим скриптам

`require` ничего не хукает. хуки появляются только после `start()`,
снимаются через `stop({ hard = true })`.
