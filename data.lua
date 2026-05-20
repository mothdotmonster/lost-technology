function recyclingIcon(path)
	return {
		{
			icon = "__quality__/graphics/icons/recycling.png",
			icon_size = 64
		},
		{
			icon = path,
			icon_size = 64,
			scale = .3
		},
		{
			icon = "__quality__/graphics/icons/recycling-top.png",
			icon_size = 64
		}
	}
end

-- replaces circuits
local core = {
	type = "item",
	name = "lost-ai-core",
	icon = "__lost-technology__/icons/part-electronic-ai-core.png",
	icon_size = 64,
	stack_size = 200,
	subgroup = "fulgora-processes",
	order = "a[scrap]-b[core]",
	spoil_result = "lost-ai-core-dead",
	spoil_ticks = 18000,
	hidden = true
}
local deadCore = {
	type = "item",
	name = "lost-ai-core-dead",
	icon = "__lost-technology__/icons/part-electronic-ai-core-dead.png",
	order = "a[scrap]-b[core]",
	icon_size = 64,
	stack_size = 200,
	subgroup = "fulgora-processes"
}

-- replaces steel plate
local iron = {
	type = "item",
	name = "lost-scrap-iron",
	icon = "__lost-technology__/icons/scrap-metal-iron-3.png",
	icon_size = 64,
	stack_size = 100,
	subgroup = "fulgora-processes",
	order = "a[scrap]-c[iron]",
	pictures = {
		{filename = "__lost-technology__/icons/scrap-metal-iron-1.png", size = 64, scale = 0.5, mipmap_count = 4},
		{filename = "__lost-technology__/icons/scrap-metal-iron-2.png", size = 64, scale = 0.5, mipmap_count = 4},
		{filename = "__lost-technology__/icons/scrap-metal-iron-3.png", size = 64, scale = 0.5, mipmap_count = 4}
	}
}
-- replaces copper cable
local cable = {
	type = "item",
	name = "lost-scrap-cable",
	icon = "__lost-technology__/icons/part-cable-solder-2.png",
	icon_size = 64,
	stack_size = 200,
	subgroup = "fulgora-processes",
	order = "a[scrap]-c[cable]",
	pictures = {
		{filename = "__lost-technology__/icons/part-cable-solder-1.png", size = 64, scale = 0.5, mipmap_count = 4},
		{filename = "__lost-technology__/icons/part-cable-solder-2.png", size = 64, scale = 0.5, mipmap_count = 4},
		{filename = "__lost-technology__/icons/part-cable-solder-3.png", size = 64, scale = 0.5, mipmap_count = 4}
	}
}
-- replaces battery
local battery = {
	type = "item",
	name = "lost-scrap-battery",
	icon = "__lost-technology__/icons/part-electronic-transformer-1.png",
	icon_size = 64,
	stack_size = 200,
	subgroup = "fulgora-processes",
	order = "a[scrap]-c[battery]",
	pictures = {
		{filename = "__lost-technology__/icons/part-electronic-transformer-1.png", size = 64, scale = 0.5, mipmap_count = 4},
		{filename = "__lost-technology__/icons/part-electronic-transformer-2.png", size = 64, scale = 0.5, mipmap_count = 4}
	}
}

local coreRecycling = {
	type = "recipe",
	name = "lost-ai-core-recycling",
	category = "recycling",
	subgroup = "fulgora-processes",
	order = "a[trash]-b[core]",
	icons = recyclingIcon("__lost-technology__/icons/part-electronic-ai-core.png"),
	ingredients = {{type = "item", name = "lost-ai-core", amount = 1}},
	results = {
		{type = "item", name = "lost-scrap-iron", amount = 1, probability = 0.5},
		{type = "item", name = "lost-scrap-cable", amount = 1, probability = 0.5},
		{type = "item", name = "uranium-fuel-cell", amount = 1, probability = 0.2},
		{type = "item", name = "low-density-structure", amount = 1, probability = 0.05},
	},
	hidden = true,
	enabled = false
}

local deadCoreRecycling = {
	type = "recipe",
	name = "lost-ai-core-dead-recycling",
	category = "recycling",
	subgroup = "fulgora-processes",
	order = "a[trash]-b[core]",
	icons = recyclingIcon("__lost-technology__/icons/part-electronic-ai-core-dead.png"),
	ingredients = {{type = "item", name = "lost-ai-core-dead", amount = 1}},
	results = {
		{type = "item", name = "lost-scrap-iron", amount = 1, probability = 0.5},
		{type = "item", name = "lost-scrap-cable", amount = 1, probability = 0.5},
		{type = "item", name = "depleted-uranium-fuel-cell", amount = 1, probability = 0.2},
		{type = "item", name = "low-density-structure", amount = 1, probability = 0.05},
	},
	enabled = false
}

local ironRecycling = {
	type = "recipe",
	name = "lost-scrap-iron-recycling",
	category = "recycling",
	subgroup = "fulgora-processes",
	order = "a[trash]-c[iron]",
	icons = recyclingIcon("__lost-technology__/icons/scrap-metal-iron-3.png"),
	ingredients = {{type = "item", name = "lost-scrap-iron", amount = 1}},
	results = {
		{type = "item", name = "iron-plate", amount = 1, probability = 0.5},
		{type = "item", name = "steel-plate", amount = 1, probability = 0.2},
		{type = "item", name = "iron-gear-wheel", amount = 1, probability = 0.2}
	},
	energy_required = 0.5,
	enabled = false
}

local cableRecycling = {
	type = "recipe",
	name = "lost-scrap-cable-recycling",
	category = "recycling",
	subgroup = "fulgora-processes",
	order = "a[trash]-c[cable]",
	icons = recyclingIcon("__lost-technology__/icons/part-cable-solder-2.png"),
	ingredients = {{type = "item", name = "lost-scrap-cable", amount = 1}},
	results = {
		{type = "item", name = "copper-cable", amount = 1, probability = 0.5},
		{type = "item", name = "plastic-bar", amount = 1, probability = 0.2}
	},
	energy_required = 0.5,
	enabled = false
}

local batteryRecycling = {
	type = "recipe",
	name = "lost-scrap-battery-recycling",
	category = "recycling",
	subgroup = "fulgora-processes",
	order = "a[trash]-c[battery]",
	icons = recyclingIcon("__lost-technology__/icons/part-electronic-transformer-1.png"),
	ingredients = {{type = "item", name = "lost-scrap-battery", amount = 1}},
	results = {
		{type = "item", name = "copper-plate", amount = 1, probability = 0.6},
		{type = "item", name = "iron-plate", amount = 1, probability = 0.4},
		{type = "item", name = "battery", amount = 1, probability = 0.05}
	},
	enabled = false
}

local newScrapRecyclingResults = {
	{type = "item", name = "lost-scrap-iron", amount = 1, probability = 0.22},
	{type = "item", name = "lost-scrap-cable", amount = 1, probability = 0.12},
	{type = "item", name = "stone", amount = 1, probability = 0.1},
	{type = "item", name = "lost-scrap-battery", amount = 1, probability = 0.1},
	{type = "item", name = "lost-ai-core-dead", amount = 1, probability = 0.049},
	{type = "item", name = "lost-ai-core", amount = 1, probability = 0.001, show_details_in_recipe_tooltip = false},
	{type = "item", name = "holmium-ore", amount = 1, probability = 0.01},
	
}

local recyclingEffects = data.raw["technology"]["recycling"].effects 
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-ai-core-recycling"})
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-ai-core-dead-recycling"})
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-scrap-iron-recycling"})
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-scrap-cable-recycling"})
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-scrap-battery-recycling"})

data.raw["recipe"]["scrap-recycling"].results = newScrapRecyclingResults
data.extend{core, deadCore, iron, cable, battery, coreRecycling, deadCoreRecycling, ironRecycling, cableRecycling, batteryRecycling}