--!strict

local PartCreator = {}
PartCreator.__index = PartCreator

export type PartObject = typeof(setmetatable({}, PartCreator)) & {
    _model: BasePart,
}

function PartCreator.new(position: Vector3): PartObject
    local self = setmetatable({}, PartCreator)

    local noise: number = math.clamp(math.noise(math.sqrt(position.X * position.Z)), 0, 1)
    -- local noise: number = math.noise(math.cos(position.X + position.Z))

    local colorNoise: number = math.clamp(noise, 0, 1)

    self._model = Instance.new("Part")
    self._model.Parent = workspace
    self._model.Size = Vector3.new(1, 1, 1)
	self._model.Position = position + Vector3.new(0, noise, 0)
	self._model.Anchored = true
	self._model.Color = Color3.new(colorNoise, colorNoise, colorNoise)


    return self
end

function PartCreator.cleanup(self: PartObject)
    self._model:Destroy()
end

return PartCreator