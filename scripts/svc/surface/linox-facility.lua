---@diagnostic disable: need-check-nil, cast-local-type
local linox_map_gen   = require("prototypes.planet.map-gen")
local linox_global    = require("scripts.svc.surface.linox-global")
local factory_builder = require("scripts.svc.surface.builder.factory-builder")
local util_surface    = require("scripts.util.surface")
local bootstrap       = require("scripts.drv.bootstrap")
local rbp_text_loader = require("scripts.drv.rbp-text-loader")

local rbp_example = require("modules.rbp-example._rbp-example")

local __MODULE__ = {};

local __base_foundation_tile  = "linox-tile_linox-terminal-platform"
local __base_border_tile      = "linox-tile_linox-hazard-terminal-platform"

local __surface = nil

bootstrap.create_init_handler(function()
  local surface = __MODULE__.get()
  if surface then
    -- init 시점에 Linox Facility Surface가 존재하면 아주 높은 확률로 손상된 Surface임. 따라서 제거하는게 좋음.
    game.delete_surface(surface)
  end
end)

UTIL_create_event_handler(defines.events.on_surface_created, function(event)
  local surface = game.get_surface(event.surface_index);
  if surface and surface.name == __LINOX_SURFACE__.facility then

    local settings = linox_map_gen.facility();
    settings.seed = 0;
    settings.width = 256;
    settings.height = 256;
    surface.map_gen_settings = settings;

    surface.localised_name = { "space-location-name."..__LINOX_SURFACE__.facility }
    surface.set_property("gravity", __LINOX_PLANET__.gravity)
    surface.set_property("magnetic-field", __LINOX_PLANET__.magnetic_field)
    surface.set_property("solar-power", 0)
    surface.set_property("pressure", __LINOX_PLANET__.pressure)
    surface.set_property("linox-no-nuke", 1)
    surface.create_global_electric_network();

    __MODULE__.set_lighting(false)

    -- 중심부 공간을 만들어줌.
    surface.request_to_generate_chunks({0, 0}, 5)
    surface.force_generate_chunk_requests()

    -- 표면 중심부에 center_size 만큼의 발판을 만든다.
    local center_size = 13;
    local modify_tiles = {};
    for xx = -center_size, center_size - 1 do
      for yy = -center_size, center_size - 1 do

        if xx == -center_size or xx == center_size - 1 or
            yy == -center_size or yy == center_size - 1 then
          table.insert(modify_tiles, {
            position = { x = xx, y = yy },
            name = __base_border_tile
          });
        else
          table.insert(modify_tiles, {
            position = { x = xx, y = yy },
            name = __base_foundation_tile
          });
        end
      end
    end
    surface.set_tiles(modify_tiles);

    -- L.O.R.A.X
    util_surface.fill_tile {
      surface = surface,
      tile_name = "linox-tile_linox-datacenter",
      x1 = -21,
      y1 = -21,
      x2 = -4,
      y2 = -14,
    }

    util_surface.fill_tile {
      surface = surface,
      tile_name = "linox-tile_linox-datacenter",
      x1 = -21,
      y1 = -13,
      x2 = -14,
      y2 = -4,
    }

    -- cargo landing pad 생성
    local cargo_pad = UTIL_ensure_entity(surface, {
      name = "linox-special_facility-elevator",
      position = {0,0},
      force = "neutral",
      create_build_effect_smoke = false,
    });
    cargo_pad.destructible = false;
    cargo_pad.minable_flag = false;
    cargo_pad.operable = false;

    local pole = UTIL_ensure_entity(surface, { name = "linox-special_circuit-pole", position = {0,2}})
    pole.destructible = false
    pole.minable_flag = false
    pole.rotatable = false

    local force = game.forces["player"]
    local tech = force.technologies
    if tech["linox-technology_exploring-linox-landing-site"].researched then
      linox_global.connect_surfaces();
    end

    if tech["linox-technology_power-converter"].researched then
      UTIL_ensure_entity(surface, { name = "linox-hidden_reactive-power"}).energy = 1 * 1000 * 1000 * 1000;
    end

    UTIL_ensure_entity(surface, { name = "constant-combinator", position = { 10, -10 }, force = "neutral", create_build_effect_smoke = false, })
    UTIL_ensure_entity(surface, { name = "constant-combinator", position = { 5, -8 }, force = "neutral", create_build_effect_smoke = false, })
    UTIL_ensure_entity(surface, { name = "constant-combinator", position = { 9, -7}, force = "neutral", create_build_effect_smoke = false, })
    UTIL_ensure_entity(surface, { name = "constant-combinator", position = { -8, 8}, force = "neutral", create_build_effect_smoke = false, })
    UTIL_ensure_entity(surface, { name = "constant-combinator", position = { -6, 9}, force = "neutral", create_build_effect_smoke = false, })

    script.raise_event("linox-custom-event_on-surface-complete", {surface = surface,});
  end
end)

__MODULE__.get = function()
  if __surface == nil or __surface.valid == false then
    __surface = game.get_surface(__LINOX_SURFACE__.facility)
  end
  return __surface
end

__MODULE__.create = function()
  return UTIL_ensure_surface(__LINOX_SURFACE__.facility)
end

__MODULE__.create_radar = function()
  local surface = __MODULE__.get()

  local radar = UTIL_ensure_entity(surface, {
    name = "linox-hidden_radar",
    position = {0,0},
    force = "player",
    create_build_effect_smoke = false,
  })
  radar.destructible = false;
  radar.minable_flag = false;
  radar.operable = false;
end

__MODULE__.set_lighting = function(light)
  local surface = __MODULE__.get()

  if light then
    surface.daytime = 0;
  else
    surface.daytime = 0.5;
  end
  surface.freeze_daytime = true;
end

__MODULE__.expand_facility = function(level)
  local size = 8;
  local surface = game.get_surface(__LINOX_SURFACE__.facility);
  if not surface then return end

  surface.request_to_generate_chunks({0, 0}, 5)
  surface.force_generate_chunk_requests()

  if level == 1 then
    if surface.get_tile(0, -64).name ~= "linox-tile_out-of-map" then return end

    factory_builder.create_corridor(surface, {x = 0, y = -13}, "up", 37);
    factory_builder.create(surface, {x = 0, y = -64}, size);

    local loc = "en"
    if game.is_multiplayer() then
      loc = settings.global["linox-settings_rbp-example-multiplay-language"].value
      if loc == "auto" then
        loc = rbp_text_loader.get_first_locale()
      end
    elseif #game.connected_players > 0 then
      local p = game.connected_players[1]
      loc = p.mod_settings["linox-settings_rbp-example-local-language"].value
      if loc  == "auto" then
        loc = p.locale
      end
    end
    rbp_example.build(surface, {x = 0, y = -64}, loc)


    if settings.startup["linox-settings_hard-mode_no-starter-pack"].value then
      local box1 = surface.create_entity{name = "steel-chest", force = "player", position = { 11, -60 }}
      if box1 then
        box1.insert{name = "linox-building_fluid-elevator", count = 5};
        box1.insert{name = "linox-building_cargo-elevator", count = 5};
      end
    else
      local stor = surface.find_entities_filtered{name = "storage-chest", position = { 0, -64 }, radius = 25}
      if stor and #stor > 0 then
        stor[1].insert{ name = "chemical-plant", count = 10 }
        stor[1].insert{ name = "pipe", count = 100 }
        stor[1].insert{ name = "speed-module-3", count = 36 }
        stor[1].insert{ name = "bulk-inserter", count = 25 }
        if not settings.startup["linox-settings_hard-mode_no-logistic-system"].value then
          stor[1].insert{ name = "requester-chest", count = 10 }
          stor[1].insert{ name = "active-provider-chest", count = 10 }
        end
        stor[1].insert{ name = "beacon", count = 20 }
        stor[1].insert{ name = "pipe-to-ground", count = 10 }
        stor[1].insert{ name = "turbo-transport-belt", count = 200 }
        stor[1].insert{ name = "turbo-underground-belt", count = 25 }
        stor[1].insert{ name = "assembling-machine-3", count = 5 }
        stor[1].insert{ name = "productivity-module-3", count = 10 }
        stor[1].insert{ name = "foundry", count = 5 }

        stor[2].insert{ name = "stone", count = 1500 }
        stor[2].insert{ name = "concrete", count = 500 }
        stor[3].insert{ name = "efficiency-module-3", count = 12 }
      end


      local box1 = surface.create_entity{name = "steel-chest", force = "player", position = { 11, -60 }}
      if box1 then
        box1.insert{name = "steel-plate", count = 1000};
        box1.insert{name = "electronic-circuit", count = 800};
        box1.insert{name = "advanced-circuit", count = 1200};
        box1.insert{name = "processing-unit", count = 600};
        box1.insert{name = "iron-plate", count = 300};
        box1.insert{name = "copper-plate", count = 300};
      end

      local box2 = surface.create_entity{name = "steel-chest", force = "player", position = { 11, -59 }}
      if box2 then
        box2.insert{name = "tungsten-ore", count = 300};
        box2.insert{name = "tungsten-carbide", count = 500};
        box2.insert{name = "tungsten-plate", count = 300};
      end

      local box3 = surface.create_entity{name = "steel-chest", force = "player", position = { 11, -58 }}
      if box3 then
        box3.insert{name = "logistic-robot", count = 500};
        box3.insert{name = "construction-robot", count = 500};
        box3.insert{name = "linox-building_core-roboport", count = 12};
        box3.insert{name = "electric-engine-unit", count = 250};
      end

      local box4 = surface.create_entity{name = "steel-chest", force = "player", position = { 11, -57 }}
      if box4 then
        box4.insert{name = "rocket-silo", count = 1};
        box4.insert{name = "concrete", count = 1500};
        box4.insert{name = "refined-concrete", count = 1500};
        box4.insert{name = "electric-engine-unit", count = 250};
      end

      local box5 = surface.create_entity{name = "steel-chest", force = "player", position = { 11, -56 }}
      if box5 then
        box5.insert{name = "plastic-bar", count = 1000};
        box5.insert{name = "rocket-fuel", count = 120};
      end

      local box6 = surface.create_entity{name = "steel-chest", force = "player", position = { 11, -55 }}
      if box6 then
        box6.insert{name = "foundry", count = 10};
        box6.insert{name = "assembling-machine-3", count = 30};
        box6.insert{name = "chemical-plant", count = 20};
        box6.insert{name = "solar-panel", count = 30};
        box6.insert{name = "offshore-pump", count = 10};
        box6.insert{name = "linox-building_fluid-elevator", count = 5};
        box6.insert{name = "linox-building_cargo-elevator", count = 5};
        box6.insert{name = "bulk-inserter", count = 200};
        if not settings.startup["linox-settings_hard-mode_no-logistic-system"].value then
          box6.insert{name = "requester-chest", count = 25 }
          box6.insert{name = "active-provider-chest", count = 25 }
        end
        box6.insert{name = "storage-chest", count = 25 }
        box6.insert{name = "beacon", count = 5 }
        box6.insert{name = "speed-module-2", count = 50 }
        box6.insert{name = "productivity-module-2", count = 50 }
        box6.insert{name = "efficiency-module-2", count = 50 }
      end
    end

  elseif level == 2 then
    if surface.get_tile(64, 0).name == "linox-tile_out-of-map" then
      factory_builder.create_corridor(surface, {x = 13, y = 0}, "right", 37);
      factory_builder.create(surface, {x = 64, y = 0}, size);
    end
  elseif level == 3 then
    if surface.get_tile(0, 64).name == "linox-tile_out-of-map" then
      factory_builder.create_corridor(surface, {x = 0, y = 13}, "down", 37);
      factory_builder.create(surface, {x = 0, y = 64}, size);
    end
  elseif level == 4 then
    if surface.get_tile(-64, 0).name == "linox-tile_out-of-map" then
      factory_builder.create_corridor(surface, {x = -13, y = 0}, "left", 37);
      factory_builder.create(surface, {x = -64, y = 0}, size);
    end

  elseif level == 5 then
    if surface.get_tile(64, -64).name == "linox-tile_out-of-map" then
      factory_builder.create_corridor(surface, {x = 49, y = -64}, "left", 35);
      factory_builder.create_corridor(surface, {x = 64, y = -49}, "down", 35);
      factory_builder.create(surface, {x = 64, y = -64}, 10);
    end
  elseif level == 6 then
    if surface.get_tile(64, 64).name == "linox-tile_out-of-map" then
      factory_builder.create_corridor(surface, {x = 49, y = 64}, "left", 35);
      factory_builder.create_corridor(surface, {x = 64, y = 49}, "up", 35);
      factory_builder.create(surface, {x = 64, y = 64}, 10);
    end
  elseif level == 7 then
    if surface.get_tile(-64, 64).name == "linox-tile_out-of-map" then
      factory_builder.create_corridor(surface, {x = -49, y = 64}, "right", 35);
      factory_builder.create_corridor(surface, {x = -64, y = 49}, "up", 35);
      factory_builder.create(surface, {x = -64, y = 64}, 10);
    end
  elseif level == 8 then
    if surface.get_tile(-64, -64).name == "linox-tile_out-of-map" then
      factory_builder.create_corridor(surface, {x = -49, y = -64}, "right", 35);
      factory_builder.create_corridor(surface, {x = -64, y = -49}, "down", 35);
      factory_builder.create(surface, {x = -64, y = -64}, 10);
    end
  end
  
  local tiles = {}
  for k, v in pairs(surface.find_entities_filtered{name = "linox-special_internel-pipeline"}) do
    if surface.get_tile(v.position.x - 2.0, v.position.y).name == "linox-tile_linox-corridor-edge" then
      table.insert(tiles, { position = { x = v.position.x - 2.0, y = v.position.y - 1 }, name = "linox-tile_linox-corridor"})
      table.insert(tiles, { position = { x = v.position.x - 2.0, y = v.position.y     }, name = "linox-tile_linox-corridor"})
      table.insert(tiles, { position = { x = v.position.x - 2.0, y = v.position.y + 1 }, name = "linox-tile_linox-corridor"})
    elseif surface.get_tile(v.position.x + 2.0, v.position.y).name == "linox-tile_linox-corridor-edge" then
      table.insert(tiles, { position = { x = v.position.x + 2.0, y = v.position.y - 1 }, name = "linox-tile_linox-corridor"})
      table.insert(tiles, { position = { x = v.position.x + 2.0, y = v.position.y     }, name = "linox-tile_linox-corridor"})
      table.insert(tiles, { position = { x = v.position.x + 2.0, y = v.position.y + 1 }, name = "linox-tile_linox-corridor"})
    elseif surface.get_tile(v.position.x, v.position.y - 2.0).name == "linox-tile_linox-corridor-edge" then
      table.insert(tiles, { position = { x = v.position.x - 1, y = v.position.y - 2.0 }, name = "linox-tile_linox-corridor"})
      table.insert(tiles, { position = { x = v.position.x    , y = v.position.y - 2.0 }, name = "linox-tile_linox-corridor"})
      table.insert(tiles, { position = { x = v.position.x + 1, y = v.position.y - 2.0 }, name = "linox-tile_linox-corridor"})
    elseif surface.get_tile(v.position.x, v.position.y + 2.0).name == "linox-tile_linox-corridor-edge" then
      table.insert(tiles, { position = { x = v.position.x - 1, y = v.position.y + 2.0 }, name = "linox-tile_linox-corridor"})
      table.insert(tiles, { position = { x = v.position.x    , y = v.position.y + 2.0 }, name = "linox-tile_linox-corridor"})
      table.insert(tiles, { position = { x = v.position.x + 1, y = v.position.y + 2.0 }, name = "linox-tile_linox-corridor"})
    end
  end
  surface.set_tiles(tiles)
end;

__MODULE__.create_outer_corridor = function()
  local surface = game.get_surface(__LINOX_SURFACE__.facility);
  if not surface then return end

  if surface.get_tile(-96, -96).name ~= "linox-tile_out-of-map" then return end

  surface.request_to_generate_chunks({0, 0}, 10)
  surface.force_generate_chunk_requests()

  factory_builder.create_corridor(surface, {x = -99, y = -96}, "right", 198)
  factory_builder.create_corridor(surface, {x = 96, y = -98}, "down", 197)
  factory_builder.create_corridor(surface, {x = 98, y = 96}, "left", 197)
  factory_builder.create_corridor(surface, {x = -96, y = 98}, "up", 196)

  factory_builder.create_corridor(surface, {x = -94, y = -96}, "right", 1)
  factory_builder.create_corridor(surface, {x = -94, y = 96}, "right", 1)
  factory_builder.create_corridor(surface, {x = 93, y = -96}, "right", 1)
  factory_builder.create_corridor(surface, {x = 96, y = 93}, "down", 1)

  factory_builder.create_corridor(surface, {x = 0, y = -78}, "up", 16)
  factory_builder.create_corridor(surface, {x = 0, y = 78}, "down", 16)
  factory_builder.create_corridor(surface, {x = -78, y = 0}, "left", 16)
  factory_builder.create_corridor(surface, {x = 78, y = 0}, "right", 16)
end

return __MODULE__;