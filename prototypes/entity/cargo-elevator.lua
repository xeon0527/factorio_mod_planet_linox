local util_icon = require("scripts.util.icon")

local ref_belt = data.raw["underground-belt"]["turbo-underground-belt"];

local entity = table.deepcopy(data.raw["linked-belt"]["linked-belt"]);
entity.name = "linox-building_cargo-elevator";
entity.icon = nil
entity.icons = util_icon.recipe_icon_linox("__base__/graphics/icons/linked-belt.png", 64)
entity.hidden = false;
entity.minable.result = "linox-building_cargo-elevator";
entity.fast_replaceable_group = "transport-belt";
entity.next_upgrade = nil;
entity.belt_animation_set = ref_belt.belt_animation_set;
entity.speed = ref_belt.speed;
entity.surface_conditions = __LINOX_SURFACE_CONDITION__
entity.tile_buildability_rules = {
  {
    area = {{-0.4, -0.4}, {0.4, 0.4}},
    required_tiles = {
      layers = {
        ["linox-collision-layer_terminal"] = true},
      }
  }
}

local item = table.deepcopy(data.raw["item"]["linked-belt"])
item.name = "linox-building_cargo-elevator"
item.icon = nil
item.icons = util_icon.recipe_icon_linox("__base__/graphics/icons/linked-belt.png", 64)
item.subgroup = "belt"
item.color_hint = { text = "5" }
item.order = "b[underground-belt]-e[cargo-elevator]"
item.place_result = "linox-building_cargo-elevator"
item.default_import_location = "linox-planet_linox"
item.weight = 10 * tons

local recipe = {
  type = "recipe",
  name = "linox-building_cargo-elevator",
  energy_required = 3,
  enabled = false,
  ingredients =
  {
    {type = "item", name = "tungsten-gear-wheel", amount = 25},
    {type = "item", name = "electronic-circuit", amount = 10},
    {type = "item", name = "iron-plate", amount = 10},
    {type = "item", name = "copper-plate", amount = 10},
  },
  surface_conditions = __LINOX_SURFACE_CONDITION__,
  results = {{type="item", name="linox-building_cargo-elevator", amount=2}}
}

data:extend { entity, item, recipe, }