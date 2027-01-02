
local function _generate_outlet_recipe()
  local tint = { 222, 232, 107 }

  for _, fluid in pairs(data.raw.fluid) do
    if string.sub(fluid.name, 1, 9) ~= "parameter" and fluid.name ~= "fluid-unknown" then
      data:extend {
        {
          type = "recipe",
          name = fluid.name.."-outlet",
          localised_name = {"recipe-name.linox-recipe_wastewater-discharge"},
          categories = {"linox-recipe-category_outlet"},
          enabled = true,
          hidden_in_factoriopedia = true,
          hide_from_player_crafting = true,
          hide_from_signal_gui = true,
          energy_required = 1,
          ingredients = {
            { type = "fluid", name = fluid.name, amount = 100 },
          },
          icons = {{
            icon = "__base__/graphics/icons/offshore-pump.png",
            tint = tint,
            icon_size = 64,
          }},
          results = {},
        }
      }
    end
  end
end

local function _add_science_pack()
  for _, lab in pairs(data.raw["lab"]) do
    if lab.inputs then
      local cry_pro = false
      local no_linox_pack = true
      local red_pack = false
      for _, inputs in pairs(lab.inputs) do
        if inputs == "cryogenic-science-pack" or inputs == "promethium-science-pack" or inputs == "" then
          cry_pro = true
        elseif inputs == "automation-science-pack" then
          red_pack = true
        elseif inputs == "linox-item_linox-science-pack" then
          no_linox_pack = false
          break
        end
      end

      if cry_pro and no_linox_pack and red_pack then
        table.insert(lab.inputs, "linox-item_linox-science-pack")
      end
    end
  end
end

local function _insert_linox_science_pack(tech)
  if tech.unit and tech.unit.ingredients then
    for _, ingredients in pairs(tech.unit.ingredients) do
      if ingredients[1] == "linox-item_linox-science-pack" then
        return
      end
    end
    table.insert(tech.unit.ingredients, {"linox-item_linox-science-pack", 1})
  end
end

local function _SETTINGS_enable_science_pack()
  local _enable_aquilo = settings.startup["linox-settings_hard-mode_enable-science-pack_aquilo"].value
  local _enable_promethium = settings.startup["linox-settings_hard-mode_enable-science-pack_promethium"].value
  local _enable_infinity = settings.startup["linox-settings_hard-mode_enable-science-pack_infinite"].value

  if _enable_aquilo or _enable_promethium then
    _add_science_pack()

    -- Addition of Linox Science Pack
    _insert_linox_science_pack(data.raw["technology"]["planet-discovery-aquilo"])
    if _enable_promethium then
      _insert_linox_science_pack(data.raw["technology"]["promethium-science-pack"])
    end

    for _, t in pairs(data.raw["technology"]) do
      if t.unit and t.unit.ingredients then
        local _cryogenic = false
        local _promethium = false
        local _red_pack = false

        for _, ingredients in pairs(t.unit.ingredients) do
          if ingredients[1] == "cryogenic-science-pack" then _cryogenic = true end
          if ingredients[1] == "promethium-science-pack" then _promethium = true end
          if ingredients[1] == "automation-science-pack" then _red_pack = true end
        end

        -- 프로메튬이면 프로메튬 팩이 요구될 때 다 넣으면 됨
        -- 아퀼로는 프로메튬 팩이 없어야됨
        if ((_enable_aquilo and _cryogenic and not _promethium) or (_enable_promethium and _promethium)) and _red_pack then
          if t.max_level and t.max_level == "infinite" then 
            if _enable_infinity then
              _insert_linox_science_pack(t)
            end 
          else
            _insert_linox_science_pack(t)
          end
        end
      end
    end
  end
end

local function _apply_tile_collision(allow_types, collision_layer_name)
  local allow_type_set = {}
  for _, type_name in pairs(allow_types) do allow_type_set[type_name] = true end

  for type_name in pairs(defines.prototypes.entity) do
    if not allow_type_set[type_name] then
      for _, entity in pairs(data.raw[type_name] or {}) do
        local flags = {}
        for _, flag in pairs(entity.flags or {}) do flags[flag] = true end
        if flags["player-creation"] and entity.collision_box then
          local rules = entity.tile_buildability_rules

          if rules and #rules > 0 then
            for _, rule in pairs(rules) do
              rule.colliding_tiles = rule.colliding_tiles or { layers = {} }
              rule.colliding_tiles.layers[collision_layer_name] = true
            end
          else
            entity.tile_buildability_rules = {
              {
                area = table.deepcopy(entity.collision_box),
                colliding_tiles = { layers = { [collision_layer_name] = true }, },
              },
            }
          end
        end
      end
    end
  end
end

local function _remove_tile_collision(entity_prototype, collision_layer_name)
  local _entity_prototype = entity_prototype
  local tbr = _entity_prototype.tile_buildability_rules
  if tbr and #tbr > 0 then
    for _, rule in pairs(tbr) do
      if rule.colliding_tiles and rule.colliding_tiles.layers then
        rule.colliding_tiles.layers[collision_layer_name] = nil
      end
    end
  end
  _entity_prototype.tile_buildability_rules = tbr
end
local function _generate_tile_collision()
  _apply_tile_collision(
    {
      "inserter", "loader-1x1", "loader", "splitter", "lane-splitter",
      "transport-belt", "underground-belt", "lamp", "constant-combinator", "arithmetic-combinator", "decider-combinator", "power-switch",
      "programmable-speaker", "selector-combinator", "display-panel", "pipe", "pipe-to-ground", "pump", "offshore-pump", "electric-pole",
      "construction-robot", "logistic-robot", "solar-panel", "linked-belt",
    }, "linox-collision-layer_weak-platform")

  _apply_tile_collision(
    {
      "inserter", "loader-1x1", "loader", "splitter", "lane-splitter",
      "transport-belt", "underground-belt", "lamp", "constant-combinator", "arithmetic-combinator", "decider-combinator", "power-switch",
      "programmable-speaker", "selector-combinator", "display-panel", "pipe", "pipe-to-ground", "pump", "electric-pole",
      "construction-robot", "logistic-robot", "solar-panel", "linked-belt",
    }, "linox-collision-layer_corridor")

  _apply_tile_collision(
    {
      "inserter", "loader-1x1", "loader", "splitter", "lane-splitter",
      "transport-belt", "underground-belt", "lamp", "constant-combinator", "arithmetic-combinator", "decider-combinator", "power-switch",
      "programmable-speaker", "selector-combinator", "display-panel", "pipe", "pipe-to-ground", "pump", "electric-pole",
      "construction-robot", "logistic-robot", "solar-panel", "linked-belt", "container", "storage-tank", "radar", "accumulator",
      "logistic-container",
    }, "linox-collision-layer_strong-platform")

  _remove_tile_collision(data.raw["roboport"]["linox-building_core-roboport"], "linox-collision-layer_strong-platform")

  if mods["compaktcircuit"] then
    _remove_tile_collision(data.raw["simple-entity-with-owner"]["compaktcircuit-processor"], "linox-collision-layer_strong-platform")
    _remove_tile_collision(data.raw["simple-entity-with-owner"]["compaktcircuit-processor_1x1"], "linox-collision-layer_strong-platform")
  end

  if mods["Planet-Hopper"] and settings.startup["linox-settings_allow-hopper-launcher"].value then
    _remove_tile_collision(data.raw["rocket-silo"]["planet-hopper-launcher"], "linox-collision-layer_weak-platform")
  end
end


_generate_outlet_recipe()
_SETTINGS_enable_science_pack()
_generate_tile_collision()

data.raw["lab"]["linox-building_linox-supercomputer"].inputs =
{
  "linox-item_lava-data-card",
  "linox-item_rare-earth-data-card",
  "linox-item_samarium-data-card",
  "linox-item_dysprosium-data-card",
  "linox-item_neodymium-data-card",
  "linox-item_erbium-data-card",
}

data.raw["beacon"]["linox-building_erbium-beacon"].collision_mask = table.deepcopy(data.raw["beacon"]["beacon"].collision_mask)
data.raw["pump"]["linox-building_turbo-pump"].collision_mask = table.deepcopy(data.raw["pump"]["pump"].collision_mask)