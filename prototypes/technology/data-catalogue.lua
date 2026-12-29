local util_icon = require("scripts.util.icon")

data:extend {
  {
    type = "technology",
    name = "linox-technology_chemical-particle-filtering",
    order = "linox",
    icon = "__linox__/graphics/technology/chemical-filter.png",
    icon_size = 640,
    prerequisites = {
      "linox-technology_build-data-catalog",
    },
    unit =
    {
      count = 1000,
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "unlock-recipe", recipe = "linox-building_chemical-filter" },
      { type = "unlock-recipe", recipe = "linox-recipe_chemical-filter_holmium-solution" },
    },
    ignore_tech_cost_multiplier = true,
  },

  {
    type = "technology",
    name = "linox-technology_waste-water-treatment",
    order = "linox",
    icons = util_icon.technology_icon_linox_mod("__space-age__/graphics/technology/fish-breeding.png", 256),
    prerequisites = {
      "linox-technology_build-data-catalog",
      "linox-technology_turbo-pump",
    },
    unit =
    {
      count = 1000,
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "unlock-recipe", recipe = "linox-building_outlet" },
    },
    ignore_tech_cost_multiplier = true,
  },

  {
    type = "technology",
    name = "linox-technology_ground-platform-expansion",
    order = "linox",
    icons = util_icon.technology_icon_linox_mod("__space-age__/graphics/technology/foundation.png", 256, {1.0, 0.66, 0.66}),
    prerequisites = {
      "linox-technology_build-data-catalog",
      "linox-technology_rocket-silo-foundation",
    },
    unit =
    {
      count = 1000,
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
      },
      time = 60
    },
    ignore_tech_cost_multiplier = true,
  },



  {
    type = "technology",
    name = "linox-technology_neodymium-extraction",
    order = "linox",
    icon = "__linox__/graphics/technology/neodymium-extraction.png",
    icon_size = 500,
    prerequisites = {
      "linox-technology_chemical-particle-filtering",
      "linox-technology_waste-water-treatment"
    },
    unit =
    {
      count = 2000,
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "unlock-recipe", recipe = "low-concentration-neodymium-solution" },
      { type = "unlock-recipe", recipe = "high-concentration-neodymium-solution" },
      { type = "unlock-recipe", recipe = "neodymium-solution" },
      { type = "unlock-recipe", recipe = "neodymium-oxide" },
      { type = "unlock-recipe", recipe = "neodymium-powder" },
    },
    ignore_tech_cost_multiplier = true,
  },

  {
    type = "technology",
    name = "linox-technology_neodymium-data-card",
    order = "linox",
    icons = {
      {
        icon = "__space-exploration-graphics__/graphics/technology/catalogue/base-catalogue-2.png",
        icon_size = 128,
      },
      {
        icon = "__space-exploration-graphics__/graphics/technology/catalogue/mask-catalogue-2.png",
        icon_size = 128,
      },
    },
    prerequisites = {
      "linox-technology_neodymium-extraction",
    },
    unit =
    {
      count = 2000,
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "unlock-recipe", recipe = "linox-item_neodymium-data-card" },
    },
    ignore_tech_cost_multiplier = true,
    essential = true,
  },

  {
    type = "technology",
    name = "linox-technology_neodymium-permanent-magnet",
    order = "linox",
    icons = {
      {
        icon = "__linox__/graphics/technology/white-cube.png",
        icon_size = 256,
      },
    },
    prerequisites = {
      "linox-technology_neodymium-data-card",
    },
    unit =
    {
      count = 1500,
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
        {"linox-item_neodymium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "unlock-recipe", recipe = "neodymium-permanent-magnet" },
    },
    ignore_tech_cost_multiplier = true,
  },

  {
    type = "technology",
    name = "linox-technology_neodymium-permanent-magnet-generator",
    order = "linox",
    icons = {
      {
        icon = "__space-exploration-graphics__/graphics/technology/big-turbine.png",
        icon_size = 128,
      },
    },
    prerequisites = {
      "linox-technology_neodymium-permanent-magnet",
      --"uranium-processing",
    },
    unit =
    {
      count = 1500,
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
        {"linox-item_neodymium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "unlock-recipe", recipe = "linox-building_neodymium-permanent-magnet-generator" },
      { type = "unlock-recipe", recipe = "linox-building_huge-heat-exchanger" },
    },
    ignore_tech_cost_multiplier = true,
  },

  {
    type = "technology",
    name = "linox-technology_neodymium-permanent-magnet-inserter",
    order = "linox",
    icons = {
      {
        icon = "__linox__/graphics/technology/neodymium-inserter.png",
        icon_size = 256,
      },
    },
    prerequisites = {
      "linox-technology_neodymium-permanent-magnet",
      "stack-inserter",
    },
    unit =
    {
      count = 1500,
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
        {"linox-item_neodymium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "unlock-recipe", recipe = "linox-building_neodymium-bulk-inserter" },
      { type = "unlock-recipe", recipe = "linox-building_neodymium-stack-inserter" },
    },
    ignore_tech_cost_multiplier = true,
  },


  {
    type = "technology",
    name = "linox-technology_erbium-extraction",
    order = "linox",
    icon = "__linox__/graphics/technology/erbium-extraction.png",
    icon_size = 500,
    prerequisites = {
      "linox-technology_chemical-particle-filtering",
      "linox-technology_waste-water-treatment"
    },
    unit =
    {
      count = 2000,
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "unlock-recipe", recipe = "low-concentration-erbium-solution" },
      { type = "unlock-recipe", recipe = "high-concentration-erbium-solution" },
      { type = "unlock-recipe", recipe = "erbium-solution" },
      { type = "unlock-recipe", recipe = "erbium-oxide" },
      { type = "unlock-recipe", recipe = "erbium-powder" },
    },
    ignore_tech_cost_multiplier = true,
  },

  {
    type = "technology",
    name = "linox-technology_erbium-data-card",
    order = "linox",
    icon = "__space-exploration-graphics__/graphics/technology/catalogue/energy-catalogue-2.png",
    icon_size = 128,
    prerequisites = {
      "linox-technology_erbium-extraction",
    },
    unit =
    {
      count = 2000,
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "unlock-recipe", recipe = "linox-item_erbium-data-card" },
    },
    ignore_tech_cost_multiplier = true,
    essential = true,
  },

  {
    type = "technology",
    name = "linox-technology_erbium-beacon",
    order = "linox",
    icon = "__space-exploration-graphics__/graphics/technology/wide-beacon.png",
    icon_size = 128,
    prerequisites = {
      "linox-technology_erbium-data-card",
      "effect-transmission",
    },
    unit =
    {
      count = 1500,
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
        {"linox-item_erbium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "unlock-recipe", recipe = "linox-building_erbium-beacon" },
    },
    ignore_tech_cost_multiplier = true,
  },

  {
    type = "technology",
    name = "linox-technology_rare-earth-powder-productivity",
    order = "linox",
    icons = util.technology_icon_constant_recipe_productivity("__linox__/graphics/technology/rare-earth-refining.png"),
    prerequisites = {
      "linox-technology_erbium-data-card",
      "linox-technology_neodymium-data-card",
    },
    unit =
    {
      count_formula = "L*1000",
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
        {"linox-item_neodymium-data-card", 1},
        {"linox-item_erbium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      {
        type = "change-recipe-productivity",
        recipe = "linox-recipe_rare-earth-refining",
        change = 0.1
      },
    },
    max_level = "infinite",
    upgrade = true,
    ignore_tech_cost_multiplier = true,
  },

  {
    type = "technology",
    name = "linox-technology_sintering-machine-productivity",
    order = "linox",
    icons = util_icon.technology_icon_constant_recipe_productivity("__linox__/graphics/technology/sintering-machine.png", 640),
    prerequisites = {
      "linox-technology_erbium-data-card",
      "linox-technology_neodymium-data-card",
    },
    unit =
    {
      count_formula = "L*1500",
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
        {"linox-item_neodymium-data-card", 1},
        {"linox-item_erbium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "change-recipe-productivity", recipe = "linox-recipe_tungsten-sintering-plate", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_tungsten-sintering-gear-wheel", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_tungsten-sintering-stick", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_sintering-iron-plate", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_sintering-iron-gear-wheel", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_sintering-iron-stick", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_sintering-copper-plate", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_sintering-copper-cable", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_sintering-steel-plate", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_sintered-carbide", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "samarium", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "neodymium-permanent-magnet", change = 0.1 },
    },
    max_level = 50,
    upgrade = true,
    ignore_tech_cost_multiplier = true,
  },

  {
    type = "technology",
    name = "linox-technology_chemical-tank-productivity",
    order = "linox",
    icons = util_icon.technology_icon_constant_recipe_productivity("__linox__/graphics/technology/chemical-tank.png", 640),
    prerequisites = {
      "linox-technology_erbium-data-card",
      "linox-technology_neodymium-data-card",
    },
    unit =
    {
      count_formula = "L*1500",
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
        {"linox-item_neodymium-data-card", 1},
        {"linox-item_erbium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "change-recipe-productivity", recipe = "erbium-solution", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "neodymium-solution", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "dysprosium-powder", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_chemical-tank_heavy-oil-cracking", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_chemical-tank_light-oil-cracking", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_chemical-tank_sulfuric-acid", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_chemical-tank_lubricant", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_froth-flotation-processing", change = 0.1 },
    },
    max_level = 50,
    upgrade = true,
    ignore_tech_cost_multiplier = true,
  },

  {
    type = "technology",
    name = "linox-technology_chemical-filter-productivity",
    order = "linox",
    icons = util_icon.technology_icon_constant_recipe_productivity("__linox__/graphics/technology/chemical-filter.png", 640),
    prerequisites = {
      "linox-technology_erbium-data-card",
      "linox-technology_neodymium-data-card",
    },
    unit =
    {
      count_formula = "L*1500",
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
        {"linox-item_neodymium-data-card", 1},
        {"linox-item_erbium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "change-recipe-productivity", recipe = "erbium-oxide", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "neodymium-oxide", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_chemical-filter_holmium-solution", change = 0.1 },
    },
    max_level = 50,
    upgrade = true,
    ignore_tech_cost_multiplier = true,
  },

  {
    type = "technology",
    name = "linox-technology_planetary-power-converter-capacity",
    order = "linox",
    icon = "__space-exploration-graphics__/graphics/technology/accumulator.png",
    icon_size = 128,
    prerequisites = {
      "linox-technology_erbium-data-card",
      "linox-technology_neodymium-data-card",
    },
    unit =
    {
      count_formula = "2^(L-1)*1000",
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
        {"linox-item_neodymium-data-card", 1},
        {"linox-item_erbium-data-card", 1},
      },
      time = 60
    },
    max_level = "infinite",
    upgrade = true,
    ignore_tech_cost_multiplier = true,
  },

  {
    type = "technology",
    name = "linox-technology_outer-corridor-open",
    order = "linox",
    icon = "__linox__/graphics/technology/expanding-factory.png",
    icon_size = 256,
    prerequisites = {
      "linox-technology_expanding-factory-7",
    },
    unit =
    {
      count = 1500,
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
        {"linox-item_neodymium-data-card", 1},
        {"linox-item_erbium-data-card", 1},
      },
      time = 60
    },
    ignore_tech_cost_multiplier = true,
  },

  {
    type = "technology",
    name = "linox-technology_pipeline-productivity",
    order = "linox",
    icons = util_icon.technology_icon_constant_mining_productivity("__space-exploration-graphics__/graphics/technology/radiator-blue.png", 128),
    prerequisites = {
      "linox-technology_erbium-data-card",
      "linox-technology_neodymium-data-card",
    },
    unit =
    {
      count_formula = "L*1000",
      ingredients =
      {
        {"linox-item_lava-data-card", 1},
        {"linox-item_rare-earth-data-card", 1},
        {"linox-item_samarium-data-card", 1},
        {"linox-item_dysprosium-data-card", 1},
        {"linox-item_neodymium-data-card", 1},
        {"linox-item_erbium-data-card", 1},
      },
      time = 60
    },
    effects =
    {
      { type = "change-recipe-productivity", recipe = "linox-recipe_internel-pipeline_crude-oil", change = 0.1 },
      { type = "change-recipe-productivity", recipe = "linox-recipe_internel-pipeline_sulfuric-acid", change = 0.1 },
    },
    max_level = "infinite",
    upgrade = true,
    ignore_tech_cost_multiplier = true,
  },
}

if settings.startup["linox-settings_hard-mode_enable-science-pack_aquilo"].value or settings.startup["linox-settings_hard-mode_enable-science-pack_promethium"].value then
  data:extend {
    {
      type = "technology",
      name = "linox-technology_linox-science-pack",
      order = "linox",
      icon = "__space-exploration-graphics__/graphics/technology/vulcanite-processing.png",
      icon_size = 128,
      prerequisites = {
        "linox-technology_neodymium-data-card",
        "linox-technology_erbium-data-card",
      },
      unit =
      {
        count = 1000,
        ingredients =
        {
          {"linox-item_lava-data-card", 1},
          {"linox-item_rare-earth-data-card", 1},
          {"linox-item_samarium-data-card", 1},
          {"linox-item_dysprosium-data-card", 1},
          {"linox-item_neodymium-data-card", 1},
          {"linox-item_erbium-data-card", 1},
        },
        time = 60
      },
      effects =
      {
        { type = "unlock-recipe", recipe = "linox-item_linox-science-pack" },
      },
      ignore_tech_cost_multiplier = true,
      essential = true,
    },
  }
end