local tint = {225, 225, 225}

data:extend {
  {
    type = "item",
    name = "neodymium-powder",
    icons = {
      {
        icon = "__linox__/graphics/icons/white-powder.png",
        icon_size = 64,
        tint = tint
      },
    },
    subgroup = "vulcanus-processes",
    order = "c[tungsten]-ac",
    stack_size = 200,
    weight = 1 * kg,
    default_import_location = "linox-planet_linox",
  },


  
  {
    type = "recipe",
    name = "neodymium-powder",
    categories = {"smelting"},
    energy_required = 1,
    enabled = false,
    ingredients =
    {
      {type = "item", name = "neodymium-oxide", amount = 1},
    },
    results = {
      {type = "item", name = "neodymium-powder", amount = 1},
    },
    allow_productivity = true,
    auto_recycle = false,

    surface_conditions = __LINOX_SURFACE_CONDITION__,
  }
}