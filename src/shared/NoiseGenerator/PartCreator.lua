--!strict

local PartCreator = {}
PartCreator.__index = PartCreator

export type PartObject = typeof(setmetatable({}, PartCreator)) & {
    _model: BasePart,
}

function PartCreator.new(position: Vector3): PartObject
    local self = setmetatable({}, PartCreator)
	
    self._model = Instance.new("Part")
    self._model.Parent = workspace
    self._model.Size = Vector3.new(1, 1, 1)
	self._model.Position = position + Vector3.new(0, math.noise(math.log(position.X + position.Z)) * 10, 0)
	self._model.Anchored = true
	self._model.Color = Color3.new(0, self._model.Position.Y / 10, 0)


    return self
end

function PartCreator.cleanup(self: PartObject)
    self._model:Destroy()
end

return PartCreator