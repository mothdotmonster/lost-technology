function recyclingIcon(path)
	return {
		{
			icon = "__recycler__/graphics/icons/recycling.png",
			icon_size = 64
		},
		{
			icon = path,
			icon_size = 64,
			scale = .4
		},
		{
			icon = "__recycler__/graphics/icons/recycling-top.png",
			icon_size = 64
		}
	}
end

function smeltingIcon(ingredientPath, resultPath)
	icons = {
		{
			icon = ingredientPath,
			icon_size = 64,
			scale = .4,
			shift = {-6, -6},
			draw_background = true
		},
		{
			icon = resultPath,
			icon_size = 64,
			scale = .4,
			shift = {6, 6},
			draw_background = true
		},
		{
			icon = "__base__/graphics/icons/signal/signal-fire.png",
			icon_size = 64,
			scale = .3,
			shift = {-10,8},
			draw_background = true
		}
	}
	return icons
end

function iconWithIngredient(topPath, bottomPath)
	icons = {
		{
			icon = bottomPath,
			icon_size = 64,
			scale = .5,
			shift = {4, 4},
			draw_background = true
		},
		{
			icon = topPath,
			icon_size = 64,
			scale = .3,
			shift = {-8, -8},
			draw_background = true
		}
	}
	return icons
end

-- replaces circuits
local core = {
	type = "item",
	name = "lost-ai-core",
	icon = "__lost-technology__/icons/part-electronic-ai-core.png",
	icon_size = 64,
	stack_size = 200,
	subgroup = "fulgora-processes",
	order = "a[scrap]-c[core]",
	spoil_result = "lost-ai-core-dead",
	spoil_ticks = 18000,
	hidden = true
}
local deadCore = {
	type = "item",
	name = "lost-ai-core-dead",
	icon = "__lost-technology__/icons/part-electronic-ai-core-dead.png",
	order = "a[scrap]-d[core]",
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
	order = "a[scrap]-d[iron]",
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
	order = "a[scrap]-d[cable]",
	pictures = {
		{filename = "__lost-technology__/icons/part-cable-solder-1.png", size = 64, scale = 0.5, mipmap_count = 4},
		{filename = "__lost-technology__/icons/part-cable-solder-2.png", size = 64, scale = 0.5, mipmap_count = 4},
		{filename = "__lost-technology__/icons/part-cable-solder-3.png", size = 64, scale = 0.5, mipmap_count = 4}
	},
	fuel_value = "2MJ",
	fuel_categories = {"chemical"},
	burnt_result = "lost-scrap-copper",
	auto_recycle = false
}
-- replaces battery
local battery = {
	type = "item",
	name = "lost-scrap-battery",
	icon = "__lost-technology__/icons/part-electronic-transformer-1.png",
	icon_size = 64,
	stack_size = 200,
	subgroup = "fulgora-processes",
	order = "a[scrap]-d[battery]",
	pictures = {
		{filename = "__lost-technology__/icons/part-electronic-transformer-1.png", size = 64, scale = 0.5, mipmap_count = 4},
		{filename = "__lost-technology__/icons/part-electronic-transformer-2.png", size = 64, scale = 0.5, mipmap_count = 4}
	}
}

local copper = {
	type = "item",
	name = "lost-scrap-copper",
	icon = "__lost-technology__/icons/scrap-metal-copper-2.png",
	icon_size = 64,
	stack_size = 200,
	subgroup = "fulgora-processes",
	order = "a[scrap]-d[copper]",
	pictures = {
		{filename = "__lost-technology__/icons/scrap-metal-copper-1.png", size = 64, scale = 0.5, mipmap_count = 4},
		{filename = "__lost-technology__/icons/scrap-metal-copper-2.png", size = 64, scale = 0.5, mipmap_count = 4},
		{filename = "__lost-technology__/icons/scrap-metal-copper-3.png", size = 64, scale = 0.5, mipmap_count = 4}
	}
}

local coreRecycling = {
	type = "recipe",
	name = "lost-ai-core-recycling",
	categories = {"recycling"},
	subgroup = "fulgora-processes",
	order = "a[trash]-c[core]",
	icons = recyclingIcon("__lost-technology__/icons/part-electronic-ai-core.png"),
	ingredients = {{type = "item", name = "lost-ai-core", amount = 1}},
	results = {
		{type = "item", name = "lost-scrap-iron", amount = 1, independent_probability = 0.5},
		{type = "item", name = "lost-scrap-cable", amount = 1, independent_probability = 0.5},
		{type = "item", name = "uranium-fuel-cell", amount = 1, independent_probability = 0.2},
		{type = "item", name = "low-density-structure", amount = 1, independent_probability = 0.05},
	},
	hidden = true,
	enabled = false
}

local deadCoreRecycling = {
	type = "recipe",
	name = "lost-ai-core-dead-recycling",
	categories = {"recycling"},
	subgroup = "fulgora-processes",
	order = "a[trash]-d[core]",
	icons = recyclingIcon("__lost-technology__/icons/part-electronic-ai-core-dead.png"),
	ingredients = {{type = "item", name = "lost-ai-core-dead", amount = 1}},
	results = {
		{type = "item", name = "lost-scrap-iron", amount = 1, independent_probability = 0.5},
		{type = "item", name = "lost-scrap-cable", amount = 1, independent_probability = 0.5},
		{type = "item", name = "depleted-uranium-fuel-cell", amount = 1, independent_probability = 0.2},
		{type = "item", name = "low-density-structure", amount = 1, independent_probability = 0.05},
	},
	enabled = false
}

local ironRecycling = {
	type = "recipe",
	name = "lost-scrap-iron-recycling",
	categories = {"recycling"},
	subgroup = "fulgora-processes",
	order = "a[trash]-d[iron]",
	icons = recyclingIcon("__lost-technology__/icons/scrap-metal-iron-3.png"),
	ingredients = {{type = "item", name = "lost-scrap-iron", amount = 1}},
	results = {
		{type = "item", name = "iron-plate", amount = 1, independent_probability = 0.5},
		{type = "item", name = "steel-plate", amount = 1, independent_probability = 0.2},
		{type = "item", name = "iron-gear-wheel", amount = 1, independent_probability = 0.2}
	},
	energy_required = 0.5,
	enabled = false,
	auto_recycle = false
}

local cableRecycling = {
	type = "recipe",
	name = "lost-scrap-cable-recycling",
	categories = {"recycling"},
	subgroup = "fulgora-processes",
	order = "a[trash]-d[cable]",
	icons = recyclingIcon("__lost-technology__/icons/part-cable-solder-2.png"),
	ingredients = {{type = "item", name = "lost-scrap-cable", amount = 1}},
	results = {
		{type = "item", name = "copper-cable", amount = 1, independent_probability = 0.5},
		{type = "item", name = "plastic-bar", amount = 1, independent_probability = 0.2}
	},
	energy_required = 0.5,
	enabled = false,
	auto_recycle = false
}

local batteryRecycling = {
	type = "recipe",
	name = "lost-scrap-battery-recycling",
	categories = {"recycling", "crafting"},
	subgroup = "fulgora-processes",
	order = "a[trash]-d[battery]",
	icons = recyclingIcon("__lost-technology__/icons/part-electronic-transformer-1.png"),
	ingredients = {{type = "item", name = "lost-scrap-battery", amount = 1}},
	results = {
		{type = "item", name = "copper-plate", amount = 1, independent_probability = 0.6},
		{type = "item", name = "iron-plate", amount = 1, independent_probability = 0.4},
		{type = "item", name = "battery", amount = 1, independent_probability = 0.05}
	},
	enabled = false,
	auto_recycle = false
}

local earlyIronRecycling = {
	type = "recipe",
	name = "lost-scrap-iron-recycling-early",
	categories = {"smelting"},
	subgroup = "fulgora-processes",
	order = "a[trash]-b[iron]",
	icons = smeltingIcon("__lost-technology__/icons/scrap-metal-iron-3.png", "__base__/graphics/icons/iron-plate.png"),
	ingredients = {{type = "item", name = "lost-scrap-iron", amount = 1}},
	results = {
		{type = "item", name = "iron-plate", amount = 1, independent_probability = 0.5},
		{type = "item", name = "steel-plate", amount = 1, independent_probability = 0.05}
	},
	energy_required = 2,
	enabled = false,
	auto_recycle = false
}

local earlyCableRecycling = {
	type = "recipe",
	name = "lost-scrap-cable-recycling-early",
	categories = {"smelting"},
	subgroup = "fulgora-processes",
	order = "a[trash]-b[cable]",
	icons = smeltingIcon("__lost-technology__/icons/part-cable-solder-2.png",  "__base__/graphics/icons/copper-cable.png"),
	ingredients = {{type = "item", name = "lost-scrap-cable", amount = 1}},
	results = {
		{type = "item", name = "copper-cable", amount = 1, independent_probability = 0.5}
	},
	energy_required = 2,
	enabled = false,
	auto_recycle = false
}

local copperSmelting = {
	type = "recipe",
	name = "lost-scrap-copper-recycling-early",
	categories = {"smelting"},
	subgroup = "fulgora-processes",
	order = "a[trash]-b[copper]",
	icons = smeltingIcon("__lost-technology__/icons/scrap-metal-copper-2.png",  "__base__/graphics/icons/copper-plate.png"),
	ingredients = {{type = "item", name = "lost-scrap-copper", amount = 1}},
	results = {
		{type = "item", name = "copper-plate", amount = 1, independent_probability = 0.2}
	},
	energy_required = 2,
	enabled = false,
	auto_recycle = false
}

local copperRecycling = {
	type = "recipe",
	name = "lost-scrap-copper-recycling",
	categories = {"recycling"},
	subgroup = "fulgora-processes",
	order = "a[trash]-d[copper]",
	icons = recyclingIcon("__lost-technology__/icons/scrap-metal-copper-2.png"),
	ingredients = {{type = "item", name = "lost-scrap-copper", amount = 1}},
	results = {
		{type = "item", name = "copper-cable", amount = 1, independent_probability = 0.1},
		{type = "item", name = "copper-plate", amount = 1, independent_probability = 0.2}
	},
	energy_required = 0.5,
	enabled = false,
	auto_recycle = false
}

local newScrapRecyclingResults = {
	{type = "item", name = "lost-scrap-iron", amount = 1, independent_probability = 0.22},
	{type = "item", name = "lost-scrap-cable", amount = 1, independent_probability = 0.12},
	{type = "item", name = "stone", amount = 1, independent_probability = 0.1},
	{type = "item", name = "lost-scrap-battery", amount = 1, independent_probability = 0.1},
	{type = "item", name = "lost-ai-core-dead", amount = 1, independent_probability = 0.049},
	{type = "item", name = "lost-ai-core", amount = 1, independent_probability = 0.001, show_details_in_recipe_tooltip = false},
	{type = "item", name = "holmium-ore", amount = 1, independent_probability = 0.01},
	
}

data.raw["recipe"]["scrap-recycling"].results = newScrapRecyclingResults

local recyclingEffects = data.raw["technology"]["recycling"].effects 
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-ai-core-recycling"})
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-ai-core-dead-recycling"})
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-scrap-iron-recycling"})
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-scrap-cable-recycling"})
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-scrap-battery-recycling"})
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-scrap-copper-recycling"})
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-scrap-cable-recycling-early"})
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-scrap-iron-recycling-early"})
table.insert(recyclingEffects, {type = "unlock-recipe", recipe = "lost-scrap-copper-recycling-early"})

-- monkeypatch furnaces to work with the stuff i added
for _, furnace in pairs(data.raw["furnace"]) do
	if (furnace.result_inventory_size <= 2) then
		furnace.result_inventory_size = 2
	end
	if (furnace.energy_source.burnt_inventory_size == nil) then
		furnace.energy_source.burnt_inventory_size = 1
	end
end

local altSpidertronRecipe = table.deepcopy(data.raw["recipe"]["spidertron"])

altSpidertronRecipe.name = "lost-spidertron-with-core"
altSpidertronRecipe.ingredients = {
	{
		amount = 4,
		name = "exoskeleton-equipment",
		type = "item"
	},
	{
		amount = 2,
		name = "fission-reactor-equipment",
		type = "item"
	},
	{
		amount = 1,
		name = "rocket-turret",
		type = "item"
	},
	{
		amount = 2,
		name = "radar",
		type = "item"
	},
	{
		amount = 1,
		name = "lost-ai-core-dead",
		type = "item"
	}
}
altSpidertronRecipe.icons = iconWithIngredient("__lost-technology__/icons/part-electronic-ai-core-dead.png", "__base__/graphics/icons/spidertron.png")
altSpidertronRecipe.auto_recycle = false

local spidertronEffects = data.raw["technology"]["spidertron"].effects 
table.insert(spidertronEffects, {type = "unlock-recipe", recipe = "lost-spidertron-with-core"})

data.extend{core, deadCore, iron, cable, battery, coreRecycling, deadCoreRecycling, ironRecycling, cableRecycling, batteryRecycling, earlyCableRecycling, earlyIronRecycling, copper, copperSmelting, altSpidertronRecipe, copperRecycling}

-- backup recipes to prevent you from getting entirely trapped if you install APS but not Fulgoran Sludge
-- this is not the intended play style, but i don't want to add a hard dependency on ANOTHER mod which adds divisive changes...
local backupSulfuricAcid = {
	type = "recipe",
	name = "lost-backup-sulfuric-acid",
	categories = {"crafting-with-fluid"},
	subgroup = "fulgora-processes",
	order = "a[trash]-e[acid]",
	ingredients = {{type = "item", name = "battery", amount = 1}},
	results = {
		{type = "fluid", name = "sulfuric-acid", amount = 20, independent_probability = 0.5},
		{type = "item", name = "copper-plate", amount = 1, independent_probability = 0.1},
		{type = "item", name = "iron-plate", amount = 1, independent_probability = 0.1}
	},
	main_product = "sulfuric-acid",
	energy_required = 0.5,
	enabled = false,
	icons = iconWithIngredient("__base__/graphics/icons/battery.png", "__base__/graphics/icons/fluid/sulfuric-acid.png"),
	auto_recycle = false
}

local backupRocketFuel = {
	type = "recipe",
	name = "lost-backup-rocket-fuel",
	categories = {"crafting-with-fluid"},
	subgroup = "fulgora-processes",
	order = "a[trash]-e[fuel]",
	ingredients = {{type = "fluid", name = "heavy-oil", amount = 100}},
	results = {
		{type = "item", name = "rocket-fuel", amount = 1}
	},
	energy_required = 30,
	enabled = false,
	icons = iconWithIngredient("__base__/graphics/icons/fluid/heavy-oil.png", "__base__/graphics/icons/rocket-fuel.png"),
	auto_recycle = false
}

if mods["any-planet-start"] then
	APS.add_planet{name = "fulgora", filename = "__lost-technology__/aps.lua", technology = "planet-discovery-fulgora"}
	if not mods["fulgoran-sludge-fork"] or mods["fulgoran-sludge"] then
		data.extend{backupSulfuricAcid, backupRocketFuel}
		local utils = require("__any-planet-start__/utils") --[[@as APS.utils]]
		utils.add_recipes("oil-processing", {"lost-backup-sulfuric-acid", "lost-backup-rocket-fuel"})
	end
end
