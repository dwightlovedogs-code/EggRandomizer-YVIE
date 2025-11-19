-- Egg Pet + Weight Randomizer Script

local Pets = {
    {name = "Bunny", chance = 50},
    {name = "Cat", chance = 30},
    {name = "Deer", chance = 15},
    {name = "Phoenix", chance = 5}
}

local function hatchEgg()
    local total = 0
    for _, pet in ipairs(Pets) do
        total += pet.chance
    end

    local randomNum = math.random(1, total)
    local current = 0

    for _, pet in ipairs(Pets) do
        current += pet.chance
        if randomNum <= current then
            return pet.name
        end
    end
end

local function randomWeight(minWeight, maxWeight)
    return math.random(minWeight, maxWeight)
end

local function hatchEggWithWeight()
    local pet = hatchEgg()
    local weight = randomWeight(200, 1500)
    return pet, weight
end

local petName, petWeight = hatchEggWithWeight()
print("You hatched: " .. petName .. " (Weight: " .. petWeight .. "g)")
