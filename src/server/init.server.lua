local ReplicatedStorage = game:GetService("ReplicatedStorage")

local NoiseGenerator = require(ReplicatedStorage.Shared.NoiseGenerator)

local Noise: NoiseGenerator.grid = NoiseGenerator.new(Vector2.new(200, 200))
Noise:render()