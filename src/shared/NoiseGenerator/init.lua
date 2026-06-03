--!strict

local PartCreator = require(script.PartCreator)

local NoiseGenerator = {}
NoiseGenerator.__index = NoiseGenerator

local START_POSITION: Vector3 = Vector3.new(0, 5, 0)

type GridData = { content: {PartCreator.PartObject}, axis: Vector2 }

export type grid = typeof(setmetatable({} :: GridData, NoiseGenerator))

function NoiseGenerator.new(axis: Vector2): grid
    assert(axis, "Must provide axis: Vector2")

    local self = setmetatable({
        content = {},
        axis = axis
    }, NoiseGenerator) :: grid

    return self
end

function NoiseGenerator.render(self: grid)
    task.spawn(function()
        for i = 0, (START_POSITION.X + self.axis.X), 1 do
            for j = 0, (START_POSITION.Z + self.axis.Y), 1 do
                table.insert(
                    self.content,
                    PartCreator.new(Vector3.new(i, START_POSITION.Y, j))
                )
            end
        end
    end)
end

return NoiseGenerator